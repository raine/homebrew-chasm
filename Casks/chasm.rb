cask "chasm" do
  version "0.1.6"
  sha256 "346cfa7f253f7f24a820246b94997985ff132a3f3993731af555ceedffbc7c1f"

  url "https://github.com/raine/chasm/releases/download/v#{version}/chasm-#{version}-macos-aarch64.tar.gz"
  name "Chasm"
  desc "Coding agent workspace with a built-in terminal multiplexer"
  homepage "https://chasm.raine.dev/"

  auto_updates true
  depends_on arch: :arm64
  container type: :naked

  # The file picker script's code signature lives in extended attributes.
  # Homebrew's default tar extraction omits them for non-root users.
  preflight do
    archive = staged_path/"chasm-#{version}-macos-aarch64.tar.gz"
    system_command "/usr/bin/tar", args: ["--xattrs", "-xzf", archive, "-C", staged_path]
    system_command "/usr/bin/codesign", args: ["--verify", "--deep", "--strict", staged_path/"Chasm.app"]
    ::Cask::Quarantine.propagate(from: archive, to: staged_path)
    archive.delete
  end

  app "Chasm.app"
  binary "#{appdir}/Chasm.app/Contents/MacOS/chasm"
end
