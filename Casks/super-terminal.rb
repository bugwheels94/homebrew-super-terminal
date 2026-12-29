cask "super-terminal" do
  version "4.3.0"
  sha256 "76395b9ff2336ab57ceb33f67af87512fe36c874a53648d538de7875a335e93f"

  url "https://github.com/bugwheels94/super-terminal/releases/download/v4.3.0/Super.Terminal_4.3.0_aarch64.dmg"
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
