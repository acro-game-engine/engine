#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Mail and the guild bank (ACRO_NEEDS 18): the social operations that move items and money.
// Each runs on the zone server hosting the character, as one atomic edit of its inventory and one
// stored letter or bank record:
//
// - with a store that is both the inventory store and the social store (`MemoryGameStore`,
//   `PostgresGameStore`), one `GameplayTransaction` holds both, with the record's revision
//   checked (another zone server that took the same letter first makes this one fail), and the
//   database's item index refuses an instance held in two places;
// - with separate stores (save game slots), items leaving an inventory are committed there
//   first and items entering one are taken out of the record first; if the second commit fails
//   the first is put back. A crash between the two can lose an item, never duplicate it.

extension SocialNode {
    // MARK: Transactions

    /// Runs `body` on `entity`'s inventory and commits it with `social` (built after `body`
    /// succeeded). `leaving`: items go from the inventory to the record (else the other way),
    /// which picks the order without a shared transaction.
    func commitItems(_ entity: Entity, reason: String, leaving: Bool, social: @escaping () throws -> [SocialRecordCommit],
                     _ body: (inout InventoryEdit) throws -> Void) -> SocialResult {
        guard let store else { return .refused(.storeFailed, "no social store") }
        var changes: [SocialRecordCommit] = []
        var buildError: Error?
        let shared = world.gameplayTransactionStore.map { ($0 as AnyObject) === (store as AnyObject) } ?? false
        if shared, world.items.store != nil {
            let committed = world.commitInventory(entity, reason: reason, also: {
                do { changes = try social() } catch { buildError = error }
                return GameplayTransaction(social: changes)
            }, body)
            if let buildError { return .refused(.badRequest, "\(buildError)") }
            guard committed != nil else { return refusal(world.lastItemError) }
            return SocialResult()
        }
        // Separate stores: two commits in a safe order.
        guard let old = world.get(Inventory.self, for: entity) else { return .refused(.inventory, "no inventory") }
        if leaving {
            guard world.commitInventory(entity, reason: reason, body) != nil else { return refusal(world.lastItemError) }
            do {
                changes = try social()
                try store.commitSocial(changes)
            } catch {
                countFailure()
                // Put the items back (the inventory moved on by one revision).
                world.commitInventory(entity, reason: "\(reason) undone") { edit in edit.inventory = Self.restoring(old, over: edit.inventory) }
                return .refused(.storeFailed, "the social store refused the change: \(error)")
            }
            return SocialResult()
        }
        // Items entering the inventory: check the edit on a copy, take them out of the record, then commit the inventory.
        var trial = InventoryEdit(old, definition: { [unowned self] in world.items.definition($0, table: old.table) }, newID: { 0 })
        do { try body(&trial) } catch let error as ItemError { return refusal(error) } catch { return .refused(.inventory, "\(error)") }
        var before: [SocialRecord?] = []
        do {
            changes = try social()
            before = changes.map { (try? store.loadSocial(kind: $0.kind, key: $0.key)) ?? nil }
            try store.commitSocial(changes)
        } catch {
            countFailure()
            return .refused(.storeFailed, "the social store refused the change: \(error)")
        }
        guard world.commitInventory(entity, reason: reason, body) != nil else {
            // Put the records back as they were.
            let undo = zip(changes, before).map { change, old -> SocialRecordCommit in
                let expected = change.data == nil ? 0 : change.newRevision
                guard let old else { return .delete(kind: change.kind, key: change.key, expectedRevision: expected, reason: "\(reason) undone") }
                return SocialRecordCommit(kind: old.kind, key: old.key, index: old.index, expectedRevision: expected, expires: old.expires, data: old.data,
                                          reason: "\(reason) undone")
            }
            try? store.commitSocial(undo)
            return refusal(world.lastItemError)
        }
        return SocialResult()
    }

    static func restoring(_ old: Inventory, over current: Inventory) -> Inventory {
        var restored = old
        restored.revision = current.revision
        return restored
    }

    func refusal(_ error: ItemError?) -> SocialResult {
        countRefusal()
        guard let error else { return .refused(.inventory, "refused") }
        switch error.failure {
        case .storeFailed:
            countFailure()
            return .refused(error.message.contains("revision") || error.message.contains("moved on") ? .bankBusy : .storeFailed, error.message)
        case .notEnoughMoney: return .refused(.notEnoughMoney, error.message)
        default: return .refused(.inventory, error.message)
        }
    }

    // MARK: Mail

    /// Sends a letter from `entity` to the character named `name`: the items (whole bag stacks,
    /// unbound) and money leave its inventory, with postage, in the same commit that stores the
    /// letter. `cod`: the recipient pays this to take the items.
    @discardableResult
    public func sendMail(from entity: Entity, to name: String, subject: String = "", body: String = "", items: [TradeItem] = [], money: Int = 0,
                         cod: Int = 0) -> SocialResult {
        guard let owner = owner(of: entity) else { return .refused(.notLoggedIn, "no Inventory.owner on that entity") }
        guard let (to, toName) = findCharacter(named: name) else { countRefusal(); return .refused(.notFound, "no character named \(name)") }
        guard to != owner else { countRefusal(); return .refused(.badRequest, "you can't mail yourself") }
        let subject = SocialHub.clean(subject), body = body.trimmingCharacters(in: .whitespacesAndNewlines)
        guard subject.count <= settings.maxSubject, body.count <= settings.maxBody else { countRefusal(); return .refused(.tooLong, "the subject or text is too long") }
        guard items.count <= settings.maxMailItems else { countRefusal(); return .refused(.badRequest, "at most \(settings.maxMailItems) items") }
        guard money >= 0, cod >= 0 else { countRefusal(); return .refused(.badRequest, "negative money") }
        guard cod == 0 || !items.isEmpty else { countRefusal(); return .refused(.badRequest, "cash on delivery needs items") }
        guard Set(items.map(\.location)).count == items.count else { countRefusal(); return .refused(.badRequest, "an item twice") }
        guard !(subject.isEmpty && body.isEmpty && items.isEmpty && money == 0) else { countRefusal(); return .refused(.empty, "an empty letter") }
        if let store, (try? store.findSocial(kind: SocialKind.mail, index: to).count) ?? 0 >= settings.maxMailbox {
            countRefusal()
            return .refused(.mailboxFull, "\(toName)'s mailbox is full")
        }
        let postage = settings.postage + settings.postagePerItem * items.count
        let now = clock()
        let senderName = presence(of: owner)?.name ?? world.get(Name.self, for: entity)?.value ?? owner
        var mail = Mail(id: newMailID(), from: owner, fromName: senderName, to: to, toName: toName, subject: subject, body: body, money: money, cod: cod,
                        sent: now, expires: now + settings.mailLifetime)
        let result = commitItems(entity, reason: "mail", leaving: true, social: {
            try [SocialRecordCommit(kind: SocialKind.mail, key: mail.id, index: mail.to, expectedRevision: 0, expires: mail.expires,
                                    value: Mail.stored(mail, revision: 1), items: mail.items, reason: "mail sent")]
        }) { edit in
            let (total, overflow) = money.addingReportingOverflow(postage)
            guard !overflow, edit.inventory.money >= total else { throw ItemError(.notEnoughMoney, "not enough money (postage \(postage))") }
            edit.inventory.money -= total
            for item in items {
                guard !item.location.isEquipment else { throw ItemError(.badLocation, "unequip it first") }
                guard let x = edit.inventory.item(at: item.location) else { throw ItemError(.noItem, "nothing at \(item.location)") }
                guard x.boundTo.isEmpty else { throw ItemError(.invalidRequest, "\(x.item) is soulbound") }
                mail.items.append(try edit.remove(at: item.location, expect: item.expect, retire: false))
            }
        }
        guard result.succeeded else { return result }
        countMail(sent: true)
        notify(.mailSent, owner: owner, target: to, text: senderName)
        return SocialResult(message: "sent to \(toName)")
    }

    /// `owner`'s letters, newest first.
    public func mailbox(of owner: String) -> [Mail] {
        guard let store, let records = try? store.findSocial(kind: SocialKind.mail, index: owner) else { return [] }
        return records.compactMap { record in
            guard var mail = try? record.decode(Mail.self) else { return nil }
            mail.revision = record.revision
            return mail
        }.sorted { ($0.sent, $0.id) > ($1.sent, $1.id) }
    }

    /// Unread letters of `owner`.
    public func unreadMail(of owner: String) -> Int { mailbox(of: owner).filter { !$0.read }.count }

    private func loadMail(_ id: String, for owner: String) -> Result<Mail, SocialFailure> {
        guard let store, let record = try? store.loadSocial(kind: SocialKind.mail, key: id), var mail = try? record.decode(Mail.self) else {
            return .failure(.noMail)
        }
        mail.revision = record.revision
        guard mail.to == owner else { return .failure(.noMail) }
        return .success(mail)
    }

    private func mailCommit(_ mail: Mail, reason: String) throws -> SocialRecordCommit {
        try SocialRecordCommit(kind: SocialKind.mail, key: mail.id, index: mail.to, expectedRevision: mail.revision, expires: mail.expires,
                               value: Mail.stored(mail, revision: mail.revision + 1), items: mail.items, reason: reason)
    }

    /// Takes item `index` of letter `id` into `entity`'s bags (all or nothing). An unpaid COD
    /// letter takes its price from the inventory first and sends it to the sender as a letter, in
    /// the same commit.
    @discardableResult
    public func takeMailItem(_ id: String, index: Int, by entity: Entity) -> SocialResult {
        guard let owner = owner(of: entity) else { return .refused(.notLoggedIn, "no Inventory.owner on that entity") }
        guard case .success(var mail) = loadMail(id, for: owner) else { countRefusal(); return .refused(.noMail, "no such letter") }
        guard index >= 0, index < mail.items.count else { countRefusal(); return .refused(.badRequest, "no item \(index) in that letter") }
        let item = mail.items.remove(at: index)
        let cod = mail.cod
        let now = clock()
        var payment: Mail?
        if cod > 0 {
            payment = Mail(id: newMailID(), from: owner, fromName: mail.toName, to: mail.from, toName: mail.fromName, subject: "COD payment: \(mail.subject)",
                           money: cod, sent: now, expires: now + settings.mailLifetime, kind: "codPayment")
            mail.cod = 0
        }
        mail.read = true
        let result = commitItems(entity, reason: "mail", leaving: false, social: {
            var changes = [try self.mailCommit(mail, reason: "mail item taken")]
            if let payment {
                changes.append(try SocialRecordCommit(kind: SocialKind.mail, key: payment.id, index: payment.to, expectedRevision: 0, expires: payment.expires,
                                                      value: Mail.stored(payment, revision: 1), reason: "cod payment"))
            }
            return changes
        }) { edit in
            if cod > 0 {
                guard edit.inventory.money >= cod else { throw ItemError(.notEnoughMoney, "the letter costs \(cod) (cash on delivery)") }
                edit.inventory.money -= cod
            }
            try edit.add(item)
        }
        guard result.succeeded else { return result }
        countMail(sent: false)
        if let payment { notify(.mailSent, owner: owner, target: payment.to, text: payment.fromName) }
        return SocialResult(message: "took \(item.item) ×\(item.count)")
    }

    /// Takes a letter's money (refused while its COD is unpaid: take an item first).
    @discardableResult
    public func takeMailMoney(_ id: String, by entity: Entity) -> SocialResult {
        guard let owner = owner(of: entity) else { return .refused(.notLoggedIn, "no Inventory.owner on that entity") }
        guard case .success(var mail) = loadMail(id, for: owner) else { countRefusal(); return .refused(.noMail, "no such letter") }
        guard mail.money > 0 else { countRefusal(); return .refused(.badRequest, "no money in that letter") }
        guard mail.cod == 0 else { countRefusal(); return .refused(.codUnpaid, "pay the cash on delivery first") }
        let money = mail.money
        mail.money = 0
        mail.read = true
        let result = commitItems(entity, reason: "mail", leaving: false, social: { [try self.mailCommit(mail, reason: "mail money taken")] }) { edit in
            let (sum, overflow) = edit.inventory.money.addingReportingOverflow(money)
            guard !overflow else { throw ItemError(.badCount, "too much money") }
            edit.inventory.money = sum
        }
        guard result.succeeded else { return result }
        countMail(sent: false)
        return SocialResult(message: "took \(money)")
    }

    /// Marks a letter read.
    @discardableResult
    public func readMail(_ id: String, by owner: String) -> SocialResult {
        guard case .success(var mail) = loadMail(id, for: owner) else { return .refused(.noMail, "no such letter") }
        guard !mail.read else { return SocialResult() }
        mail.read = true
        return commitRecord { [try self.mailCommit(mail, reason: "mail read")] }
    }

    /// Deletes an empty letter (one with items or money must be emptied or returned).
    @discardableResult
    public func deleteMail(_ id: String, by owner: String) -> SocialResult {
        guard case .success(let mail) = loadMail(id, for: owner) else { return .refused(.noMail, "no such letter") }
        guard mail.isEmpty else { return .refused(.badRequest, "take or return what it holds first") }
        return commitRecord { [.delete(kind: SocialKind.mail, key: mail.id, expectedRevision: mail.revision, reason: "mail deleted")] }
    }

    /// Sends a letter back to its sender (not a returned letter or a COD payment).
    @discardableResult
    public func returnMail(_ id: String, by owner: String) -> SocialResult {
        guard case .success(let mail) = loadMail(id, for: owner) else { return .refused(.noMail, "no such letter") }
        guard !mail.returned, mail.kind == "player" else { return .refused(.badRequest, "that letter can't be returned") }
        let back = mail.returnedToSender(now: clock(), lifetime: settings.returnedMailLifetime)
        var stored = back
        stored.revision = mail.revision
        let result = commitRecord { [try self.mailCommit(stored, reason: "mail returned")] }
        if result.succeeded { notify(.mailSent, owner: owner, target: back.to, text: back.fromName) }
        return result
    }

    private func commitRecord(_ changes: () throws -> [SocialRecordCommit]) -> SocialResult {
        guard let store else { return .refused(.storeFailed, "no social store") }
        do {
            try store.commitSocial(try changes())
            return SocialResult()
        } catch let error as GameStoreError {
            countFailure()
            return .refused(error.conflict ? .bankBusy : .storeFailed, error.message)
        } catch {
            countFailure()
            return .refused(.storeFailed, "\(error)")
        }
    }

    // MARK: Guild bank

    /// The bank of `owner`'s guild (as stored now), or nil.
    public func guildBank(of owner: String) -> GuildBank? {
        guard let guild = guilds[owner], let store, let record = try? store.loadSocial(kind: SocialKind.guildBank, key: guild.id),
              var bank = try? record.decode(GuildBank.self) else { return nil }
        bank.revision = record.revision
        return bank
    }

    private func bankCommit(_ bank: GuildBank, reason: String) throws -> SocialRecordCommit {
        try SocialRecordCommit(kind: SocialKind.guildBank, key: bank.guild, expectedRevision: bank.revision, value: GuildBank.stored(bank),
                               items: bank.items, reason: reason)
    }

    private func bankContext(_ entity: Entity) -> Result<(owner: String, guild: GuildView, bank: GuildBank), SocialResult> {
        guard let owner = owner(of: entity) else { return .failure(.refused(.notLoggedIn, "no Inventory.owner on that entity")) }
        guard let guild = guilds[owner] else { return .failure(.refused(.notInGuild, "you aren't in a guild")) }
        guard let bank = guildBank(of: owner) else { return .failure(.refused(.notFound, "the guild has no bank")) }
        return .success((owner, guild, bank))
    }

    private func log(_ bank: inout GuildBank, _ owner: String, _ action: String, item: String = "", count: Int = 0, money: Int = 0, tab: Int = -1) {
        bank.log.append(GuildBankLogEntry(time: clock(), owner: owner, name: presence(of: owner)?.name ?? owner, action: action, item: item, count: count,
                                          money: money, tab: tab))
        if bank.log.count > 200 { bank.log.removeFirst(bank.log.count - 200) }
    }

    private var today: Int { Int((clock() / 86400).rounded(.down)) }

    /// Puts the whole stack at `location` in `tab` (`slot`, else the first free one; onto a stack
    /// of the same item when it fits).
    @discardableResult
    public func depositToGuildBank(from location: ItemLocation, expect: UInt64 = 0, tab: Int, slot: Int? = nil, by entity: Entity) -> SocialResult {
        let context = bankContext(entity)
        guard case .success(var ctx) = context else { if case .failure(let r) = context { countRefusal(); return r }; return SocialResult() }
        guard ctx.guild.permissions.contains(.bankDeposit) else { countRefusal(); return .refused(.noPermission, "your rank can't deposit") }
        guard tab >= 0, tab < ctx.bank.tabs.count else { countRefusal(); return .refused(.badRequest, "no tab \(tab)") }
        guard !location.isEquipment else { countRefusal(); return .refused(.inventory, "unequip it first") }
        guard let inventory = world.get(Inventory.self, for: entity), let x = inventory.item(at: location) else {
            countRefusal()
            return .refused(.inventory, "nothing at \(location)")
        }
        let maxStack = world.items.definition(x.item, table: inventory.table)?.maxStack ?? 1
        var target = slot
        if let s = target {
            guard s >= 0, s < ctx.bank.tabs[tab].slots.count else { countRefusal(); return .refused(.badRequest, "no slot \(s)") }
            if let there = ctx.bank.tabs[tab].slots[s], !(there.stacks(with: x) && there.count + x.count <= maxStack) {
                countRefusal()
                return .refused(.bankFull, "slot \(s) holds something else")
            }
        } else {
            target = ctx.bank.tabs[tab].slots.firstIndex { $0 == nil }
        }
        guard let s = target else { countRefusal(); return .refused(.bankFull, "that tab is full") }
        let owner = ctx.owner
        let result = commitItems(entity, reason: "guild bank", leaving: true, social: { [unowned self] in
            [try bankCommit(ctx.bank, reason: "deposit")]
        }) { edit in
            guard edit.inventory.item(at: location)?.boundTo.isEmpty ?? false else { throw ItemError(.invalidRequest, "soulbound items stay with you") }
            let taken = try edit.remove(at: location, expect: expect, retire: false)
            if var there = ctx.bank.tabs[tab].slots[s] {
                there.count += taken.count
                ctx.bank.tabs[tab].slots[s] = there
            } else {
                ctx.bank.tabs[tab].slots[s] = taken
            }
            self.log(&ctx.bank, owner, "deposit", item: taken.item, count: taken.count, tab: tab)
        }
        guard result.succeeded else { return result }
        countBank(deposit: true)
        notify(.guildBankChanged, owner: owner, target: ctx.guild.id)
        return SocialResult(message: "deposited")
    }

    /// Takes `count` (nil: all) of the stack in `tab` slot `slot` into the bags, within the rank's
    /// daily limit for that tab.
    @discardableResult
    public func withdrawFromGuildBank(tab: Int, slot: Int, count: Int? = nil, expect: UInt64 = 0, by entity: Entity) -> SocialResult {
        let context = bankContext(entity)
        guard case .success(var ctx) = context else { if case .failure(let r) = context { countRefusal(); return r }; return SocialResult() }
        guard ctx.guild.permissions.contains(.bankWithdrawItems) else { countRefusal(); return .refused(.noPermission, "your rank can't withdraw items") }
        guard tab >= 0, tab < ctx.bank.tabs.count, slot >= 0, slot < ctx.bank.tabs[tab].slots.count, var there = ctx.bank.tabs[tab].slots[slot] else {
            countRefusal()
            return .refused(.badRequest, "nothing there")
        }
        if expect != 0, there.id != expect { countRefusal(); return .refused(.bankBusy, "that slot holds another item now") }
        let n = count ?? there.count
        guard n >= 1, n <= there.count else { countRefusal(); return .refused(.badRequest, "can't take \(n) of \(there.count)") }
        let rank = ctx.guild.rank >= 0 && ctx.guild.rank < ctx.guild.ranks.count ? ctx.guild.ranks[ctx.guild.rank] : nil
        let limit = ctx.guild.leader == ctx.owner ? -1 : rank?.withdrawalsPerDay(tab: tab) ?? 0
        var used = ctx.bank.withdrawals[ctx.owner] ?? GuildWithdrawals(day: today)
        if used.day != today { used = GuildWithdrawals(day: today) }
        guard limit < 0 || used.count(tab: tab) < limit else {
            countRefusal()
            return .refused(.limitReached, "your rank withdraws \(limit) stacks a day from this tab")
        }
        var taken = there
        if n == there.count {
            ctx.bank.tabs[tab].slots[slot] = nil
        } else {
            guard let id = world.items.newInstanceID() else { countFailure(); return .refused(.storeFailed, "no new item id") }
            there.count -= n
            ctx.bank.tabs[tab].slots[slot] = there
            taken.count = n
            taken.id = id
        }
        while used.tabs.count <= tab { used.tabs.append(0) }
        used.tabs[tab] += 1
        ctx.bank.withdrawals[ctx.owner] = used
        log(&ctx.bank, ctx.owner, "withdraw", item: taken.item, count: taken.count, tab: tab)
        let bank = ctx.bank
        let result = commitItems(entity, reason: "guild bank", leaving: false, social: { [try self.bankCommit(bank, reason: "withdraw")] }) { edit in
            try edit.add(taken)
        }
        guard result.succeeded else { return result }
        countBank(deposit: false)
        notify(.guildBankChanged, owner: ctx.owner, target: ctx.guild.id)
        return SocialResult(message: "withdrew \(taken.item) ×\(taken.count)")
    }

    /// Moves money between `entity`'s inventory and its guild's bank (positive: deposit; negative:
    /// withdraw, within the rank's daily money limit).
    @discardableResult
    public func moveGuildMoney(_ amount: Int, by entity: Entity) -> SocialResult {
        let context = bankContext(entity)
        guard case .success(var ctx) = context else { if case .failure(let r) = context { countRefusal(); return r }; return SocialResult() }
        guard amount != 0, amount != .min else { countRefusal(); return .refused(.badRequest, "no amount") }
        if amount > 0 {
            guard ctx.guild.permissions.contains(.bankDeposit) else { countRefusal(); return .refused(.noPermission, "your rank can't deposit") }
            let (sum, overflow) = ctx.bank.money.addingReportingOverflow(amount)
            guard !overflow else { countRefusal(); return .refused(.badRequest, "too much money") }
            ctx.bank.money = sum
            log(&ctx.bank, ctx.owner, "depositMoney", money: amount)
        } else {
            let want = -amount
            guard ctx.guild.permissions.contains(.bankWithdrawMoney) else { countRefusal(); return .refused(.noPermission, "your rank can't withdraw money") }
            guard ctx.bank.money >= want else { countRefusal(); return .refused(.notEnoughMoney, "the bank has \(ctx.bank.money)") }
            let rank = ctx.guild.rank >= 0 && ctx.guild.rank < ctx.guild.ranks.count ? ctx.guild.ranks[ctx.guild.rank] : nil
            let limit = ctx.guild.leader == ctx.owner ? -1 : rank?.moneyPerDay ?? 0
            var used = ctx.bank.withdrawals[ctx.owner] ?? GuildWithdrawals(day: today)
            if used.day != today { used = GuildWithdrawals(day: today) }
            guard limit < 0 || used.money + want <= limit else {
                countRefusal()
                return .refused(.limitReached, "your rank withdraws \(limit) a day (\(max(0, limit - used.money)) left)")
            }
            used.money += want
            ctx.bank.withdrawals[ctx.owner] = used
            ctx.bank.money -= want
            log(&ctx.bank, ctx.owner, "withdrawMoney", money: want)
        }
        let bank = ctx.bank
        let result = commitItems(entity, reason: "guild bank", leaving: amount > 0, social: { [try self.bankCommit(bank, reason: "money")] }) { edit in
            if amount > 0 {
                guard edit.inventory.money >= amount else { throw ItemError(.notEnoughMoney, "not enough money") }
                edit.inventory.money -= amount
            } else {
                let (sum, overflow) = edit.inventory.money.addingReportingOverflow(-amount)
                guard !overflow else { throw ItemError(.badCount, "too much money") }
                edit.inventory.money = sum
            }
        }
        guard result.succeeded else { return result }
        countBank(deposit: amount > 0)
        notify(.guildBankChanged, owner: ctx.owner, target: ctx.guild.id)
        return SocialResult()
    }
}

extension Mail {
    /// The value stored for `mail` at `revision`.
    static func stored(_ mail: Mail, revision: UInt64) -> Mail {
        var m = mail
        m.revision = revision
        return m
    }
}

extension GuildBank {
    static func stored(_ bank: GuildBank) -> GuildBank {
        var b = bank
        b.revision = bank.revision + 1
        return b
    }
}

extension SocialResult: Error {}
