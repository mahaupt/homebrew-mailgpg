# This file is the initial template for the mahaupt/homebrew-mailgpg tap.
# Copy it to: mahaupt/homebrew-mailgpg/Casks/mailgpg.rb
# Version and sha256 are updated automatically by the release GitHub Action.

cask "mailgpg" do
  version "0.3.7"
  sha256 "4d0360e7e4e7c18fa4e32dfba9b06fd0ca3d0b144b365db7cbf9ec04548c5b1e"

  url "https://github.com/mahaupt/mailgpg/releases/download/v#{version}/MailGPG-#{version}.dmg"
  name "MailGPG"
  desc "Native macOS Mail extension for GPG email encryption and signing"
  homepage "https://github.com/mahaupt/mailgpg"

  # Minimum macOS version
  depends_on macos: :sonoma

  # GPG binary and GUI-compatible pinentry are required for all operations
  depends_on formula: "gnupg"
  depends_on formula: "pinentry-mac"

  app "MailGPG.app"

  # The app registers its bundled helper when opened; Homebrew only stops it
  # and cleans up any LaunchAgent plist written by older cask versions.
  uninstall launchctl: "com.mahaupt.mailgpg",
            quit:      "com.mahaupt.MailGPG",
            delete:    "~/Library/LaunchAgents/com.mahaupt.mailgpg.plist"

  caveats <<~EOS
    Open MailGPG.app once after every install or upgrade to register and start
    its helper:
      open /Applications/MailGPG.app

    To finish setup, enable the Mail extension:
      Mail → Settings → Extensions → MailGPG ✓

    Restart Mail if it was already open.
  EOS
end
