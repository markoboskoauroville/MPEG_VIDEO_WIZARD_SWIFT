import AppKit

let VERSION = 1
let APP_NAME = "Frame Cut (Mantra)"

func tool(_ name: String) -> URL {
    if let u = Bundle.main.url(forAuxiliaryExecutable: name) { return u }
    return URL(fileURLWithPath: "/opt/homebrew/bin/" + name)
}

func timeText(_ t: Double) -> String {
    let t = max(0, t)
    let h = Int(t) / 3600, m = (Int(t) % 3600) / 60, s = Int(t) % 60
    let ms = Int((t - floor(t)) * 1000)
    return String(format: "%d:%02d:%02d.%03d", h, m, s, ms)
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    var controller: Controller!
    func applicationDidFinishLaunching(_ n: Notification) {
        let args = CommandLine.arguments
        controller = Controller()
        buildMenu()
        controller.show()
        if let i = args.firstIndex(of: "--smoke"), i + 1 < args.count {
            var hold = 0.0
            if let h = args.firstIndex(of: "--hold"), h + 1 < args.count { hold = Double(args[h + 1]) ?? 0 }
            Smoke(controller: controller, dir: URL(fileURLWithPath: args[i + 1]), hold: hold).run()
        }
        NSApp.activate(ignoringOtherApps: true)
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ s: NSApplication) -> Bool { true }
    func application(_ s: NSApplication, openFiles names: [String]) {
        controller?.addFiles(names.map { URL(fileURLWithPath: $0) })
    }

    func buildMenu() {
        let main = NSMenu()
        func menu(_ title: String, _ items: [(String, Selector?, String, NSEvent.ModifierFlags)]) {
            let mi = NSMenuItem(); main.addItem(mi)
            let m = NSMenu(title: title); mi.submenu = m
            for (t, sel, key, mods) in items {
                if t == "-" { m.addItem(.separator()); continue }
                let it = NSMenuItem(title: t, action: sel, keyEquivalent: key)
                it.keyEquivalentModifierMask = mods
                if let sel = sel, controller.responds(to: sel) { it.target = controller }
                m.addItem(it)
            }
        }
        let c: NSEvent.ModifierFlags = [.command]
        menu(APP_NAME, [("About \(APP_NAME) v\(VERSION)", #selector(Controller.about), "", c),
                        ("-", nil, "", c),
                        ("Quit", #selector(NSApplication.terminate(_:)), "q", c)])
        menu("File", [("Add Video Files…", #selector(Controller.openFiles), "o", c),
                      ("Add DVD Folder…", #selector(Controller.openDVD), "d", c),
                      ("-", nil, "", c),
                      ("Open Project…", #selector(Controller.openProject), "o", [.command, .shift]),
                      ("Save Project…", #selector(Controller.saveProject), "s", c),
                      ("-", nil, "", c),
                      ("Export as One File…", #selector(Controller.export), "e", c)])
        menu("Edit", [("Undo", #selector(Controller.undo), "z", c),
                      ("Redo", #selector(Controller.redo), "z", [.command, .shift]),
                      ("-", nil, "", c),
                      ("Split at Playhead (S)", #selector(Controller.split), "", c),
                      ("Mark In (I)", #selector(Controller.markIn), "", c),
                      ("Mark Out (O)", #selector(Controller.markOut), "", c),
                      ("Cut Out Marked Range (X)", #selector(Controller.cutRange), "", c),
                      ("Clear Marks", #selector(Controller.clearMarks), "", c),
                      ("Delete Selected Clip (Delete)", #selector(Controller.deleteSelected), "", c),
                      ("Move Clip Left", #selector(Controller.moveLeft), "[", c),
                      ("Move Clip Right", #selector(Controller.moveRight), "]", c)])
        menu("Play", [("Play / Pause (Space)", #selector(Controller.playPause), "", c),
                      ("Full Screen on Second Screen (F)", #selector(Controller.toggleFullScreen), "f", c)])
        NSApp.mainMenu = main
    }
}
