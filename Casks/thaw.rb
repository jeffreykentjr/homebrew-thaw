cask "thaw" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "ed4575461a991cb311b696b365d6409d45c6462d7bb11ff61b915590d27396be",
         intel: "9e4d27b371d511a828ca41a6e2d1a00d8a81c35b68aefe485b2aa2e8724f1706"

  url "https://github.com/jeffreykentjr/thaw/releases/download/viewer-#{version}/Thaw-#{version}-macos-#{arch}.zip"
  name "Thaw"
  desc "Cooperative expedition game on a thawing world"
  homepage "https://github.com/jeffreykentjr/thaw"

  livecheck do
    url :url
    regex(/^viewer-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Thaw.app"

  # The app is ad hoc signed, not notarized, so Gatekeeper would block the
  # first launch of a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Thaw.app"]
  end

  zap trash: "~/Library/Application Support/thaw"
end
