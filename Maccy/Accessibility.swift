import AppKit
@preconcurrency import ApplicationServices

struct Accessibility {
  static func check(isTrusted: (CFDictionary?) -> Bool = { AXIsProcessTrustedWithOptions($0) }) -> Bool {
    let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
    return isTrusted(options)
  }
}
