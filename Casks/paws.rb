cask "paws" do
  arch arm: "-apple-silicon"

  version "1.0"
  sha256 arm:   "ab0924f32439b5dfe1261f57cba913469e0eabd82c280ab251a175a425c9b744",
         intel: "01c8a78e810f8cf0dfb456772e417c06a8d47982ebfabf249d33a449b5eecf47"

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
