cask "claude-usage-bar" do
  version "0.1.0"
  sha256 "5ad6202cec003d643eaf62df523b8bc61aca861a769342a51051d03947ce07fb"

  url "https://github.com/jesusalber1/claude-usage-bar/releases/download/v#{version}/ClaudeUsageBar.zip"
  name "Claude Usage Bar"
  desc "Menu bar app showing your Claude.ai usage at a glance"
  homepage "https://github.com/jesusalber1/claude-usage-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "ClaudeUsageBar.app"

  postflight do
    # Strip Gatekeeper quarantine since the app is ad-hoc signed.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ClaudeUsageBar.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.local.claudeusagebar.plist",
  ]
end
