import Cocoa
import WebKit

class Observer: NSObject, WKNavigationDelegate, NSWindowDelegate {
    func webView(_ view: WKWebView, didFinish navigation: WKNavigation!) {
        view.evaluateJavaScript("document.title + ' | ' + navigator.userAgent") { value, _ in
            print(value ?? "", terminator: "\n")
            fflush(stdout)
        }
    }
    func windowWillClose(_ notification: Notification) { NSApp.terminate(nil) }
}
let app = NSApplication.shared
app.setActivationPolicy(.regular)
let observer = Observer()
let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 393, height: 780), styleMask: [.titled,.closable,.resizable,.miniaturizable], backing: .buffered, defer: false)
let config = WKWebViewConfiguration()
config.websiteDataStore = .default()
let view = WKWebView(frame: .zero, configuration: config)
view.customUserAgent = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1"
view.navigationDelegate = observer
window.delegate = observer
window.title = "Surfcams • iPhone Safari user agent"
window.contentView = view
window.center()
window.makeKeyAndOrderFront(nil)
app.activate(ignoringOtherApps: true)
view.load(URLRequest(url: URL(string: "https://kuangc.github.io/surfcams-portugal/")!))
app.run()
