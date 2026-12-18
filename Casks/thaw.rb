cask "thaw" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "f85b65679cca569ded8b1b74e65b345878feb56529cc7dd59da7c4a047a6b593",
         intel: "27f02d2d1bf505eca731343439a1196296d234343e42be705cad70c3b3f75965"

  url "https://github.com/jeffreykentjr/thaw/releases/download/viewer-#{version}/Thaw-#{version}-macos-#{arch}.zip"
  name "Thaw"
  desc "Cooperative expedition game on a thawing world"
  homepage "https://github.com/jeffreykentjr/thaw"

  livecheck do
    url :url
    regex(/^viewer-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "Thaw.app"

  # The app is ad hoc signed, not notarized, so Gatekeeper would block the
  # first launch of a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Thaw.app"]
  end

  zap trash: "~/Library/Application Support/thaw"
end
