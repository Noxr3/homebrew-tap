cask "restbar" do
  version "1.1.0"
  sha256 "eeae8720bd4e71383ab4aa266126b025bb117806961eb62a52b777d8b9be13dc"

  url "https://github.com/Noxr3/RestBar/releases/download/v#{version}/RestBar.zip"
  name "RestBar"
  desc "Keeps your Mac awake while coding agents work, even with the lid closed"
  homepage "https://github.com/Noxr3/RestBar"

  depends_on macos: ">= :ventura"

  app "RestBar.app"

  uninstall quit: "io.github.noxr3.restbar"

  zap delete: "/etc/sudoers.d/restbar",
      trash:  "~/Library/Preferences/io.github.noxr3.restbar.plist"
end
