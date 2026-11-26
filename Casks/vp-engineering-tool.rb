cask "vp-engineering-tool" do
  # version und sha256 setzt der Release-Workflow des Quell-Repos. Bis zum ersten
  # Release zeigt der Cask ins Leere und bricht beim Prüfsummen-Vergleich ab — das ist
  # Absicht. `sha256 :no_check` würde stattdessen ungeprüft installieren.
  version "0.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/SteinAndreas/vp-engineering-tool-releases/releases/download/" \
      "v#{version}/VPEngineeringTool-#{version}.zip"
  name "VP Engineering Tool"
  desc "Active Sourcing und Follow-ups für die Einstellung von Ingenieuren"
  homepage "https://github.com/SteinAndreas/vp-engineering-tool-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  # MACOSX_DEPLOYMENT_TARGET der App ist 26.0; :tahoe ist Homebrews Name dafür.
  # Die Symbolform bedeutet „mindestens“; die Vergleichsform ">= :tahoe" ist deprecated.
  depends_on macos: :tahoe

  app "VPEngineeringTool.app"

  # Die App läuft in der Sandbox, ihre Daten liegen daher im Container.
  zap trash: [
    "~/Library/Containers/com.steinandreas.vp-engineering-tool",
    "~/Library/Application Scripts/com.steinandreas.vp-engineering-tool",
  ]
end
