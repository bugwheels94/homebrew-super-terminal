cask "super-terminal" do
  version "4.2.0"
  sha256 "1a8f38e6accfda911eada6d7272b46c4a3edc23aec821b8d2311f3f490eda3a9"

  url "https://github.com/bugwheels94/super-terminal/releases/download/v4.2.0/Super.Terminal_4.2.0_aarch64.dmg"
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
