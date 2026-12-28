cask "thaw" do
  version "0.3.4"
  sha256 "ad909ed64e1f6d94797502cc003557e36d2066814dd82301ff03972ed8771a70"

  url "https://github.com/jeffreykentjr/thaw/releases/download/game-#{version}/Thaw-#{version}-macos-arm64.zip"
  name "Thaw"
  desc "Cooperative expedition game on a thawing world"
  homepage "https://github.com/jeffreykentjr/thaw"

  livecheck do
    url :url
    regex(/^game-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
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
