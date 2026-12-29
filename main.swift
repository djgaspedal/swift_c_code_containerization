

import Cocoa


// THERE IS NOT ANY pure ANSI C windowing APIs available...
public class WebBrowserBase {

    //private var windowDimX = 900;
    //private var windowDimY = 900;

}

// Class is final.
// (need BOTH NSObject && NS app delegate).
final class AppDelegate: NSObject, NSApplicationDelegate {

    private var window: NSWindow? // swift window

    // did the app finish or get blu balls?
    func applicationDidFinishLaunching(_ notification: Notification) {

        let rect = NSRect(
            x: 0,
            y: 0,
            width: 900,
            height: 900
        )

        let styleMask: NSWindow.StyleMask = [
            .titled,
            .closable,
            .miniaturizable,
            .resizable
        ]

        let window = NSWindow(
            contentRect: rect,
            styleMask: styleMask,
            backing: .buffered,
            defer: false
        )

        window.title = "Initialized 900x900 Window"
        window.center()
        window.makeKeyAndOrderFront(nil)
        self.window = window

        // executable is in the front
          // when launched from a terminal
        NSApp.activate(ignoringOtherApps: true)
    }


    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        true
    }

}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()
