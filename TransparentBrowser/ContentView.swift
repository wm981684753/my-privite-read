import SwiftUI
import WebKit

struct ContentView: View {
    @State private var opacity: Double = 1.0
    @State private var urlString: String = "https://www.apple.com"
    
    var body: some View {
        VStack(spacing: 0) {
            // 工具栏
            HStack {
                TextField("输入网址", text: $urlString)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        loadURL()
                    }
                
                Button("前往") {
                    loadURL()
                }
                .buttonStyle(.borderedProminent)
                
                Divider()
                    .frame(height: 20)
                    .padding(.horizontal, 8)
                
                Text("透明度:")
                Slider(value: $opacity, in: 0.3...1.0)
                    .frame(width: 150)
                Text("\(Int(opacity * 100))%")
                    .frame(width: 40)
            }
            .padding(10)
            .background(Color(NSColor.windowBackgroundColor).opacity(0.95))
            
            // 浏览器视图
            WebView(urlString: $urlString)
                .opacity(opacity)
        }
        .frame(minWidth: 800, minHeight: 600)
    }
    
    private func loadURL() {
        if !urlString.hasPrefix("http://") && !urlString.hasPrefix("https://") {
            urlString = "https://" + urlString
        }
    }
}

struct WebView: NSViewRepresentable {
    @Binding var urlString: String
    
    func makeNSView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.allowsBackForwardNavigationGestures = true
        return webView
    }
    
    func updateNSView(_ webView: WKWebView, context: Context) {
        if let url = URL(string: urlString) {
            let request = URLRequest(url: url)
            webView.load(request)
        }
    }
}
