cask "paws" do
  arch arm: "-apple-silicon"

  version "1.0"
  sha256 arm:   "0a780d7bc9f8d727226afcf5e13cabfa8a5094546b6f6b496f722a5d25380129",
         intel: "6c98f380debe492e832ba1d84efe994c329fc6f653c7e5f665269db6ce865726"

  url "https://dl.trypaws.app/Paws-#{version}#{arch}.dmg"
  name "Paws"
  name "Paws: Keyboard & Trackpad Lock"
  desc "Lock the keyboard, mouse and trackpad while the screen and apps keep running"
  homepage "https://trypaws.app/"

  livecheck do
    url "https://dl.trypaws.app/latest.json"
    strategy :json do |json|
      json["tag_name"]&.delete_prefix("v")
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Paws.app"
  binary "#{appdir}/Paws.app/Contents/Helpers/paws"

  uninstall quit: "org.paws.Paws"

  zap trash: [
    "~/Library/Application Support/Paws",
    "~/Library/Caches/org.paws.Paws",
    "~/Library/HTTPStorages/org.paws.Paws",
    "~/Library/Logs/Paws",
    "~/Library/Preferences/org.paws.Paws.plist",
    "~/Library/Saved Application State/org.paws.Paws.savedState",
  ]
end
