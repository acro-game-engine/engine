#pragma once
#ifdef __APPLE__
// VkPhysicalDevicePortabilitySubsetFeaturesKHR (MoltenVK) lives in vulkan_beta.h.
#define VK_ENABLE_BETA_EXTENSIONS
#endif
#ifdef __ANDROID__
// vkCreateAndroidSurfaceKHR (AndroidWindow); the NDK's libvulkan.so exports it.
#define VK_USE_PLATFORM_ANDROID_KHR
#endif
#include <vulkan/vulkan.h>
