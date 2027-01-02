cask "backlot" do
  version "0.8.0-beta.14"
  sha256 "8f82a6833cd0bf24a887474fcd79fd0c09f07ac634be97ea2f51c7e60cf41bbe"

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
    printing are included, and so are PDF and CSV exports. Gorilla workbooks and
    budget and schedule XML need a separately configured integration.
  EOS
end
