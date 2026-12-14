cask "depradar" do
  version "1.0.2"
  sha256 "4bbf43599557dc7c934a02a2853783d9ce697801db6283bcb426ddc6d7a2804c"

  url "https://github.com/depradar-app/depradar/releases/download/v#{version}/DepRadar_#{version}_universal.dmg"
  name "DepRadar"
  desc "Detects outdated and vulnerable dependencies in local projects and GitHub repositories"
  homepage "https://github.com/depradar-app/depradar"

  auto_updates true
  depends_on macos: ">= :high_sierra"

  app "DepRadar.app"

  zap trash: [
    "~/Library/Application Support/com.sikander.depradar",
    "~/Library/Caches/com.sikander.depradar",
    "~/Library/Saved Application State/com.sikander.depradar.savedState",
    "~/Library/WebKit/com.sikander.depradar",
  ]
end
