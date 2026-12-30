cask "prism-tui" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2"
  sha256 arm:   "2c19ecc254d7b843a59c90a290d40f29cbae647518c51877a6c8fcafe40c0da6",
         intel: "868910c361633d79670f318c2b1fe5f43a9915ef590ba5508ab53d5d8ee6959e"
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
