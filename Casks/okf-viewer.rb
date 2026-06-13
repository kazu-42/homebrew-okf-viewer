cask "okf-viewer" do
  version "0.0.1"
  sha256 "a10447df73a8e5a957a62dad9a34698f8bdfb49e1057718ce05d2813a41abcdf"

  url "https://github.com/kazu-42/okf-viewer/releases/download/v#{version}/OKFViewer-macos.zip"
  name "OKF Viewer"
  desc "Open Knowledge Format (OKF) bundle viewer (SwiftUI + WKWebView)"
  homepage "https://github.com/kazu-42/okf-viewer"

  app "OKFViewer-macOS.app"

  caveats <<~EOS
    OKFViewer-macOS.app は未署名です。初回起動が Gatekeeper にブロックされたら:
      xattr -dr com.apple.quarantine "/Applications/OKFViewer-macOS.app"
    または Finder で右クリック →「開く」で許可してください。
  EOS
end
