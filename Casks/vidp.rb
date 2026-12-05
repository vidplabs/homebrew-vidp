# frozen_string_literal: true

cask "vidp" do
  version "0.19.0"
  sha256 "3829de295abead710b141e0c41f60b200fab6fc5659427dea0686111db19bacd"

  url "https://github.com/vidplabs/vidp/releases/download/v#{version}/vidp.app.zip"
  name "Vidp"
  desc "Minimal keyboard-driven video player built on libmpv"
  homepage "https://vidplabs.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "vidp.app"

  # Ad-hoc signed, not notarized, so Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/vidp.app"],
        must_succeed: false
  end
end
