# frozen_string_literal: true

cask "vidp" do
  version "0.23.0"
  sha256 "8c47a63ca382d3f19d472c5b5725a8d10b9641ec279439cee77238e4104d7cef"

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
  # Older Homebrew matches bare macOS symbols exactly.
  depends_on macos: (MacOSRequirement.respond_to?(:parse) ? :sequoia : ">= :sequoia")

  app "vidp.app"

  # Ad-hoc signed, not notarized, so Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/vidp.app"],
        must_succeed: false
  end
end
