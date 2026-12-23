cask "ramo" do
  version "1.1.1"
  sha256 "395ed9e2083203957c5199c6ca211e21652562a4bfd62aa3ffce60a65bd43054"

  url "https://downloads.ramogit.app/Ramo-#{version}.dmg"
  name "Ramo"
  desc "Native Git client for people who code on their own"
  homepage "https://ramogit.app/"

  livecheck do
    url "https://downloads.ramogit.app/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Ramo.app"

  zap trash: [
    "~/Library/Application Support/Ramo",
    "~/Library/Caches/app.ramo.Ramo",
    "~/Library/HTTPStorages/app.ramo.Ramo",
    "~/Library/Preferences/app.ramo.Ramo.plist",
    "~/Library/Saved Application State/app.ramo.Ramo.savedState",
  ]
end
