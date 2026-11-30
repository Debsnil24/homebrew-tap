cask "stashapp" do
  version "1.2.1"
  sha256 "56697a7d9c74464ec32229756b50d00ee5df9f733aeb316148bd0fdc48f0c710"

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
