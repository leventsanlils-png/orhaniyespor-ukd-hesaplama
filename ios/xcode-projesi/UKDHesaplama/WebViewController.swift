import UIKit
import WebKit

/// Programı (index.html) uygulama içinde çalıştırır; dosya kaydetme, paylaşma ve kopyalama
/// işlemlerini iOS'un kendi menüleriyle yapar.
final class WebViewController: UIViewController, WKNavigationDelegate, WKScriptMessageHandler, WKUIDelegate {

    private var webView: WKWebView!
    private let bg = UIColor(red: 7/255, green: 16/255, blue: 39/255, alpha: 1)

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func loadView() {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()          // verileri kalıcı sakla
        config.userContentController.add(WeakHandler(self), name: "ukd")
        webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.isOpaque = false
        webView.backgroundColor = bg
        webView.scrollView.backgroundColor = bg
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.allowsBackForwardNavigationGestures = false
        view = webView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
    }

    // Uygulama dışı bağlantılar (WhatsApp, e-posta, web) Safari / ilgili uygulamada açılır.
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let url = navigationAction.request.url else { decisionHandler(.allow); return }
        if url.isFileURL || url.scheme == "about" || url.scheme == "data" || url.scheme == "blob" {
            decisionHandler(.allow); return
        }
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
        decisionHandler(.cancel)
    }

    // target="_blank" bağlantılar
    func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration,
                 for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let url = navigationAction.request.url { UIApplication.shared.open(url) }
        return nil
    }

    // Sayfadan gelen mesajlar: save / share / copy
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any], let action = body["action"] as? String else { return }
        switch action {
        case "copy":
            UIPasteboard.general.string = body["text"] as? String ?? ""
        case "save", "share":
            guard let name = body["filename"] as? String,
                  let b64 = body["base64"] as? String,
                  let data = Data(base64Encoded: b64, options: .ignoreUnknownCharacters) else { return }
            let safeName = name.replacingOccurrences(of: "/", with: "-")
            let url = FileManager.default.temporaryDirectory.appendingPathComponent(safeName)
            do { try data.write(to: url, options: .atomic) } catch { return }
            if action == "save" {
                let picker = UIDocumentPickerViewController(forExporting: [url], asCopy: true)
                present(picker, animated: true)
            } else {
                let vc = UIActivityViewController(activityItems: [url], applicationActivities: nil)
                if let pop = vc.popoverPresentationController {   // iPad
                    pop.sourceView = view
                    pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
                    pop.permittedArrowDirections = []
                }
                present(vc, animated: true)
            }
        default:
            break
        }
    }
}

/// WKUserContentController tutma döngüsünü önler.
private final class WeakHandler: NSObject, WKScriptMessageHandler {
    weak var target: WKScriptMessageHandler?
    init(_ t: WKScriptMessageHandler) { target = t }
    func userContentController(_ c: WKUserContentController, didReceive m: WKScriptMessage) {
        target?.userContentController(c, didReceive: m)
    }
}
