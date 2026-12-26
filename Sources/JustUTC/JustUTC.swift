import AppKit

@main
@MainActor
final class JustUTC: NSObject, NSApplicationDelegate {
    static func main() {
        let app = NSApplication.shared
        let delegate = JustUTC()
        app.delegate = delegate
        withExtendedLifetime(delegate) {
            app.run()
        }
    }

    private let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private var timer: Timer?

    func applicationDidFinishLaunching(_ notification: Notification) {
        item.autosaveName = "JustUTC"
        item.button?.font = .monospacedDigitSystemFont(ofSize: NSFont.systemFontSize, weight: .regular)

        let menu = NSMenu()
        let quit = menu.addItem(withTitle: "Quit JustUTC", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        quit.target = NSApp
        item.menu = menu

        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(refresh), name: NSWorkspace.didWakeNotification, object: nil
        )
        NotificationCenter.default.addObserver(
            self, selector: #selector(refresh), name: .NSSystemClockDidChange, object: nil
        )
        refresh(notification)
    }

    @objc private func refresh(_ sender: Any) {
        timer?.invalidate()
        let clock = UTCClock(at: Date())
        item.button?.title = clock.title

        let next = Timer(
            fireAt: clock.nextMinute, interval: 0, target: self,
            selector: #selector(refresh), userInfo: nil, repeats: false
        )
        RunLoop.main.add(next, forMode: .common)
        timer = next
    }
}
