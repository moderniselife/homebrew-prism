cask "prism-tui" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1"
  sha256 arm:   "3f9921316a9079a593039b0436a0c1f8685826a1b1664872c31d59ab9e9d5889",
         intel: "74ae73d4b8dc53073092b7b0db0500df04f19c415ca70194851ad1bb35bbfe74"
  url "https://github.com/moderniselife/prism/releases/download/v#{version}/prism-tui-darwin-#{arch}.tar.gz"

  name "Prism TUI"
  desc "Terminal app for running AI apps and accounts in isolated profiles"
  homepage "https://prism.mojolayers.com/"

  binary "prism-tui"

  # The binary is unsigned: clear quarantine so Gatekeeper
  # doesn't block the first run.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/prism-tui"]
  end
end
