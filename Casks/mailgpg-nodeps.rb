# This file is the initial template for the mahaupt/homebrew-mailgpg tap.
# Copy it to: mahaupt/homebrew-mailgpg/Casks/mailgpg-nodeps.rb
# Version and sha256 are updated automatically by the release GitHub Action.

cask "mailgpg-nodeps" do
  version "0.3.11"
  sha256 "2510d95ec3e5b3c6fbadb6bdd387ec5cd39f83827d2261d15fae9c46f2186f13"

  url "https://github.com/mahaupt/mailgpg/releases/download/v#{version}/MailGPG-#{version}.dmg"
  name "MailGPG"
  desc "Native macOS Mail extension for GPG email encryption and signing without Homebrew GPG dependencies"
  homepage "https://github.com/mahaupt/mailgpg"

  # Minimum macOS version
  depends_on macos: :sonoma

  app "MailGPG.app"

  # The app registers its bundled helper when opened; Homebrew only stops it
  # and cleans up any LaunchAgent plist written by older cask versions.
  uninstall launchctl: "com.mahaupt.mailgpg",
            quit:      "com.mahaupt.MailGPG",
            delete:    "~/Library/LaunchAgents/com.mahaupt.mailgpg.plist"

  caveats <<~EOS
    This cask does not install `gnupg` or `pinentry-mac`.
    Make sure a supported `gpg` binary and GUI pinentry are already installed.

    Open MailGPG.app once after every install or upgrade to register and start
    its helper:
      open /Applications/MailGPG.app

    To finish setup, enable the Mail extension:
      Mail → Settings → Extensions → MailGPG ✓

    Restart Mail if it was already open.
  EOS
end
