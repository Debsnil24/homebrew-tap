cask "stash-clipboard" do
  version "1.2.0"
  sha256 "bbd977a2f768a5ffbbb15a0a361a8f142c1435c249a1c94dd9cbdcfce7d38e1a"

  url "https://github.com/Debsnil24/Stash/releases/download/v#{version}/Stash-#{version}.dmg"
  name "Stash"
  desc "Clipboard history manager that keeps everything local"
  homepage "https://github.com/Debsnil24/Stash"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Stash.app"

  uninstall quit: "com.debsnil.stash"

  zap trash: [
    "~/Library/Application Support/Stash",
    "~/Library/Caches/com.debsnil.stash",
    "~/Library/HTTPStorages/com.debsnil.stash",
    "~/Library/Preferences/com.debsnil.stash.plist",
  ]
end
