cask "backlot" do
  version "0.7.0-beta.10"
  sha256 "45e914ee69cd6b186816f7448983f1dbd3f0304df1680abe6e70828e3ac164e4"

  url "https://github.com/MIM18-code/homebrew-backlot/releases/download/v#{version}/Backlot-#{version}.dmg"
  name "Backlot"
  desc "Production office for film budgets, breakdowns, schedules and call sheets"
  homepage "https://github.com/MIM18-code/homebrew-backlot"

  livecheck do
    url "https://github.com/MIM18-code/homebrew-backlot/releases/latest"
    regex(%r{/tag/v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$}i)
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Backlot.app"

  # The service keeps the key for the saved ChatGPT connection in the login Keychain.
  # security exits 44 when the item is not there, which must not stop the rest of the zap.
  zap script: {
        executable:   "/usr/bin/security",
        args:         ["delete-generic-password", "-s", "Backlot ChatGPT connection", "-a", "encryption-key"],
        must_succeed: false,
        print_stderr: false,
      },
      trash:  [
        "~/.backlot",
        "~/Library/Application Support/Backlot",
        "~/Library/Caches/tv.mindinmotion.backlot",
        "~/Library/HTTPStorages/tv.mindinmotion.backlot",
        "~/Library/Preferences/tv.mindinmotion.backlot.plist",
        "~/Library/Saved Application State/tv.mindinmotion.backlot.savedState",
      ]

  caveats <<~EOS
    Script import, the script viewer, actor sides, tagged FDX export and PDF
    printing are included. Advanced Gorilla and Movie Magic budget formats
    require a separately configured integration; PDF and CSV exports are included.
  EOS
end
