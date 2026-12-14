import Foundation
import WebKit

/// Liefert die Spieldateien aus dem App-Paket (Ordner "Web") unter jahrgang://localhost/ aus.
/// So läuft das Spiel komplett offline und der Spielstand im localStorage bleibt dauerhaft erhalten.
final class BundleSchemeHandler: NSObject, WKURLSchemeHandler {
    static let scheme = "jahrgang"
    private let root: URL? = Bundle.main.resourceURL?.appendingPathComponent("Web", isDirectory: true)

    func webView(_ webView: WKWebView, start urlSchemeTask: WKURLSchemeTask) {
        guard let url = urlSchemeTask.request.url, let root = root else {
            urlSchemeTask.didFailWithError(URLError(.badURL))
            return
        }
        var path = url.path
        if path.isEmpty || path == "/" { path = "/index.html" }
        let file = root.appendingPathComponent(String(path.dropFirst())).standardizedFileURL
        let inside = file.path.hasPrefix(root.standardizedFileURL.path)

        guard inside, let data = try? Data(contentsOf: file) else {
            if let response = HTTPURLResponse(url: url, statusCode: 404, httpVersion: "HTTP/1.1",
                                              headerFields: ["Content-Type": "text/plain; charset=utf-8"]) {
                urlSchemeTask.didReceive(response)
            }
            urlSchemeTask.didReceive(Data())
            urlSchemeTask.didFinish()
            return
        }
        let headers = [
            "Content-Type": BundleSchemeHandler.mimeType(for: file.pathExtension),
            "Content-Length": String(data.count),
            "Cache-Control": "no-cache"
        ]
        if let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1", headerFields: headers) {
            urlSchemeTask.didReceive(response)
        }
        urlSchemeTask.didReceive(data)
        urlSchemeTask.didFinish()
    }

    func webView(_ webView: WKWebView, stop urlSchemeTask: WKURLSchemeTask) {}

    static func mimeType(for ext: String) -> String {
        switch ext.lowercased() {
        case "html", "htm": return "text/html; charset=utf-8"
        case "js": return "text/javascript; charset=utf-8"
        case "css": return "text/css; charset=utf-8"
        case "json": return "application/json; charset=utf-8"
        case "png": return "image/png"
        case "jpg", "jpeg": return "image/jpeg"
        case "svg": return "image/svg+xml"
        case "webp": return "image/webp"
        case "woff2": return "font/woff2"
        case "mp3": return "audio/mpeg"
        default: return "application/octet-stream"
        }
    }
}
