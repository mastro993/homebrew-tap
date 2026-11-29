cask "skillbinder@beta" do
  version "0.2.1-beta.14"
  sha256 "25fe0631fe0b41d67b51c94bab37c81c31a5feb1cc5f84cb73ac2ee658daf803"

  url "https://github.com/mastro993/SkillBinder/releases/download/v#{version}/skillbinder-#{version}-universal-apple-darwin.dmg"
  name "SkillBinder Beta"
  desc "Manage a local library of agent skills"
  homepage "https://github.com/mastro993/SkillBinder"

  livecheck do
    url "https://mastro993.github.io/SkillBinder/updates/v1/beta.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: "skillbinder"
  depends_on macos: :tahoe

  app "SkillBinder.app"
  # The `skillbinder` command (ADR 0024); Settings reads it as installed by Homebrew.
  binary "#{appdir}/SkillBinder.app/Contents/MacOS/skillbinder-cli", target: "skillbinder"

  uninstall quit: "dev.fedemas.skillbinder"

  zap trash: [
    "~/Library/Application Support/SkillBinder",
    "~/Library/Preferences/com.skillbinder.desktop.plist",
    "~/Library/Preferences/dev.fedemas.skillbinder.plist",
  ]
end
