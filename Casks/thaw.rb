cask "thaw" do
  version "0.3.0"
  sha256 "4540ed96ff08d5220bbcba58a0b4c740cf65cf343a6078fa719bd11a0dcb3cd1"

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
