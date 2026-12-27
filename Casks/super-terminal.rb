cask "super-terminal" do
  version "4.0.0"
  sha256 "4c2169dba46007c35241b14c688318a6a1445d2f9b3d9c95517cd56b7fab10b0"

  url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0/Super.Terminal_4.0.0_aarch64.dmg"
  name "Super Terminal"
  desc "Terminal management desktop app"
  homepage "https://github.com/bugwheels94/super-terminal"

  app "Super Terminal.app"

  caveats <<~CAVEATS
    To add the Claude Code hook and set up Hammerspoon (overlay, project desktops
    and their shortcuts), run:
      curl -fsSL https://raw.githubusercontent.com/bugwheels94/super-terminal/master/install.sh | sh -s -- --no-binary --claude-hooks --hammerspoon
  CAVEATS
end
