import Foundation
import Testing
@testable import EngineMCP

// JSON(data:): the direct parser keeps what JSONDecoder accepted and how it typed numbers.
@Suite struct JSONParsingTests {
    private func parse(_ text: String) -> JSON? { try? JSON(data: Data(text.utf8)) }

    @Test func numbersAreIntegersWhenWholeAndInRange() {
        #expect(parse("1") == .int(1))
        #expect(parse("-0") == .int(0))
        #expect(parse("1.0") == .int(1))
        #expect(parse("1e3") == .int(1000))
        #expect(parse("2.5e1") == .int(25))
        #expect(parse("-0.0") == .int(0))
        #expect(parse("-12.50") == .double(-12.5))
        #expect(parse("1E-2") == .double(0.01))
        #expect(parse("0.1") == .double(0.1))
        #expect(parse("9223372036854775807") == .int(.max))
        #expect(parse("-9223372036854775808") == .int(.min))
        #expect(parse("9223372036854775808") == .double(9223372036854775808))
        #expect(parse("1e400") == nil, "out of range")
    }

    @Test func stringsAndEscapes() {
        #expect(parse(#""😀""#) == .string("😀"))
        #expect(parse(#""é \"q\" a\/b \\ \n\t""#) == .string("é \"q\" a/b \\ \n\t"))
        #expect(parse(#""héllo""#) == .string("héllo"))
        #expect(parse(#""\ud800""#) == nil, "an unpaired surrogate")
        #expect(parse(#""\udc00""#) == nil)
        #expect(parse("\"a\nb\"") == nil, "a raw control character")
        #expect(parse(#""\x""#) == nil)
        #expect(parse(#""open"#) == nil)
    }

    @Test func structureAndLeniency() {
        #expect(parse(#" {"a" : [1, 2.5, true, false, null, "s", {}] } "#)
                == .object(["a": .array([.int(1), .double(2.5), .bool(true), .bool(false), .null, .string("s"), .object([:])])]))
        #expect(parse(#"{"a": 1, "a": 2}"#) == .object(["a": .int(1)]), "the first of duplicate keys, as before")
        #expect(parse("[1,]") == .array([.int(1)]), "trailing commas, as before")
        #expect(parse(#"{"a":1,}"#) == .object(["a": .int(1)]))
        #expect(parse("\u{FEFF}[]") == .array([]))
        for bad in ["01", "1.", ".5", "+1", "tru", "1 2", "", "NaN", "[1", "{\"a\" 1}", "{1:2}", "[,]"] {
            #expect(parse(bad) == nil, "\(bad.debugDescription)")
        }
        let limit = JSONTextParser.maxDepth
        #expect(parse(String(repeating: "[", count: limit + 1) + String(repeating: "]", count: limit + 1)) == nil, "nested too deeply")
        #expect(parse(String(repeating: "[", count: limit) + String(repeating: "]", count: limit)) != nil)
        #expect(parse(String(repeating: "{\"a\":", count: limit) + "1" + String(repeating: "}", count: limit)) != nil)
        #expect(parse(String(repeating: "[", count: 100_000)) == nil, "refused, not a stack overflow")
    }

    @Test func roundTripsAndIsFast() throws {
        // A tools/list-sized document: thousands of nested schema objects.
        let tool: JSON = ["name": "x.y", "description": "A tool, with \"quotes\" and é.", "inputSchema": [
            "type": "object", "properties": .object(Dictionary(uniqueKeysWithValues: (0..<40).map {
                ("p\($0)", ["type": "array", "items": ["type": "object", "properties": ["a": ["type": "number"], "b": ["enum": ["x", "y"]]]]] as JSON)
            })), "required": ["p1"]]]
        let list: JSON = ["jsonrpc": "2.0", "id": 2, "result": ["tools": .array(Array(repeating: tool, count: 1500))]]
        let data = list.data()
        #expect(data.count > 4_000_000)
        let start = Date()
        let parsed = try JSON(data: data)
        let seconds = Date().timeIntervalSince(start)
        #expect(parsed == list)
        // JSONDecoder through init(from:) took about 4 s a MB in debug builds; this is well under 1.
        #expect(seconds < Double(data.count) / 1_000_000, "\(seconds) s for \(data.count) bytes")
    }
}
