# The Homebrew cask, as `scripts/release.sh X.Y.Z --publish` writes it into the tap
# (github.com/toni1703/homebrew-termhint, Casks/termhint.rb) with the version and checksum filled in.
cask "termhint" do
  version "1.5.1"
  sha256 "24e1ca8459ec9d1a520bcc2894980d8e6ecca6c0f103fc7cd02ad6013531dfd7"

  url "https://downloads.termhint.com/Termhint-#{version}.dmg"
  name "Termhint"
  desc "Autocomplete, prompt themes, colors and language versions for any terminal"
  homepage "https://termhint.com/"

  livecheck do
    url "https://termhint.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Termhint.app"

  # Only quit: Homebrew runs an uninstall `script:` on `brew reinstall` and `brew upgrade` too, where
  # `termhint uninstall --all` would undo a working install, so the caveat asks for the Uninstall.
  uninstall quit: "dev.termhint.Termhint"

  # Not the fonts Termhint installed (~/Library/Fonts) nor the trial's keychain item (docs/adr/0009).
  zap trash: [
    "~/.cache/termhint",
    "~/.config/termhint",
    "~/.local/share/termhint/runtimes",
    "~/Library/Application Support/Termhint",
    "~/Library/Caches/dev.termhint.Termhint",
    "~/Library/HTTPStorages/dev.termhint.Termhint",
    "~/Library/Preferences/dev.termhint.Termhint.plist",
  ]

  caveats <<~EOS
    To remove Termhint, use Uninstall Termhint… in Settings → App, which runs brew itself, or run
    `termhint uninstall --all` before `brew uninstall --cask termhint`. The fonts Termhint
    installed stay: remove them in Font Book.
  EOS
end
