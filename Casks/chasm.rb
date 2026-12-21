cask "chasm" do
  version "0.1.6"
  sha256 "346cfa7f253f7f24a820246b94997985ff132a3f3993731af555ceedffbc7c1f"

  url "https://github.com/raine/chasm/releases/download/v#{version}/chasm-#{version}-macos-aarch64.tar.gz"
  name "Chasm"
  desc "Coding agent workspace with a built-in terminal multiplexer"
  homepage "https://chasm.raine.dev/"

  auto_updates true
  depends_on arch: :arm64

  app "Chasm.app"
  binary "#{appdir}/Chasm.app/Contents/MacOS/chasm"
end
