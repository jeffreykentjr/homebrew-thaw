cask "thaw" do
  version "0.3.7"
  sha256 "e78dbda3f53c5f8a1d7b0e9532bb5caee766bd5c70022d7f9298288b47178bbe"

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
