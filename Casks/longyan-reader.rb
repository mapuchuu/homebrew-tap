cask "longyan-reader" do
  version "1.2"
  sha256 "9c06f97aaec72c1dfbf87353a07a864b60d19d738090474356ab7f200b3b8e18"

  url "https://github.com/mapuchuu/longyan-reader/releases/download/v#{version}/LongyanReader-#{version}.zip"
  name "Longyan Reader"
  desc "Pop-up Chinese reader that explains each word in its sentence"
  homepage "https://longyan.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Longyan Reader.app"

  uninstall quit: "com.mapuchuu.longyanreader"

  zap trash: [
    "~/Library/Application Support/LongyanReader",
    "~/Library/Caches/com.mapuchuu.longyanreader",
    "~/Library/Caches/LongyanReader",
    "~/Library/HTTPStorages/com.mapuchuu.longyanreader",
    "~/Library/HTTPStorages/com.mapuchuu.longyanreader.binarycookies",
    "~/Library/Logs/LongyanReader",
    "~/Library/Preferences/com.mapuchuu.longyanreader.plist",
  ]
end
