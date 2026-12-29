import AppKit
@preconcurrency import ApplicationServices
import Logging

struct Accessibility {
  private static var showingInstructions = false

  static func check(isTrusted: (CFDictionary?) -> Bool = { AXIsProcessTrustedWithOptions($0) }) -> Bool {
    let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
    return isTrusted(options)
  }

  static func showInstructions() {
    guard !showingInstructions else { return }
    showingInstructions = true

    DispatchQueue.main.async {
      defer { showingInstructions = false }

      let alert = NSAlert()
      alert.alertStyle = .warning
      alert.messageText = NSLocalizedString("accessibility_permission_title", comment: "")
      alert.informativeText = NSLocalizedString("accessibility_permission_message", comment: "")
      alert.addButton(withTitle: NSLocalizedString("accessibility_permission_open_settings", comment: ""))
      alert.addButton(withTitle: NSLocalizedString("accessibility_permission_not_now", comment: ""))

      NSApp.activate(ignoringOtherApps: true)
      guard alert.runModal() == .alertFirstButtonReturn else { return }
      guard let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"),
            NSWorkspace.shared.open(url) else {
        Logger(label: "org.p0deje.Maccy").error("Failed to open Accessibility settings")
        return
      }
    }
  }
}
