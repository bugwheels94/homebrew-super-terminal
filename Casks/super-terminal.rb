cask "super-terminal" do
  version "4.1.0"
  sha256 "7055f1c757b74fb880bd2326bdf50f04c6f1d6127c228fe064950ed9b710e609"

  url "https://github.com/bugwheels94/super-terminal/releases/download/v4.1.0/Super.Terminal_4.1.0_aarch64.dmg"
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
