cask "chasm" do
  version "0.1.15"
  sha256 "19c8cead91e8f6ef90022bf55e43dadec638d4a7d7a26f665334772997a62e78"

  url "https://github.com/raine/chasm/releases/download/v#{version}/chasm-#{version}-macos-aarch64.tar.gz"
  name "Chasm"
  desc "Coding agent workspace with a built-in terminal multiplexer"
  homepage "https://chasm.raine.dev/"

  auto_updates true
  depends_on arch: :arm64
  container type: :naked

  # The file picker script's code signature lives in extended attributes.
  # Homebrew's default tar extraction omits them for non-root users.
  preflight_steps do
    archive = "{{staged_path}}/chasm-{{version}}-macos-aarch64.tar.gz"
    app = "{{staged_path}}/Chasm.app"
    run "/usr/bin/tar", args: ["--xattrs", "-xzf", archive, "-C", "{{staged_path}}"]
    run "/usr/bin/codesign", args: ["--verify", "--deep", "--strict", app]
    run "/bin/sh", args: ["-ec", <<~'SH', "quarantine", archive, app]
      if value=$(/usr/bin/xattr -p com.apple.quarantine "$1" 2>/dev/null); then
        /usr/bin/xattr -r -w com.apple.quarantine "$value" "$2"
      fi
    SH
    remove archive
  end

  app "Chasm.app"
  binary "#{appdir}/Chasm.app/Contents/MacOS/chasm"
end
