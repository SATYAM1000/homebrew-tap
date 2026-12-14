cask "baton" do
  version "0.1.0"
  sha256 "a2db9d8093caf8523faab982c46fda90c64e808f0474246e3aaf2cab36114bfa"

  url "https://github.com/SATYAM1000/baton/releases/download/v#{version}/Baton.dmg",
      verified: "github.com/SATYAM1000/baton/"
  name "Baton"
  desc "Switch between Claude Code accounts and keep one shared history"
  homepage "https://satyam1000.github.io/baton/"

  depends_on macos: :ventura

  app "Baton.app"
  binary "#{appdir}/Baton.app/Contents/Resources/bin/baton"

  # Baton is not yet signed with an Apple Developer ID. Without this, macOS
  # refuses to open the app that was just installed.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Baton.app"],
        must_succeed: false
  end

  uninstall quit: "app.baton.Baton"

  zap trash: [
    "~/.baton",
    "~/Library/Preferences/app.baton.Baton.plist",
  ]

  caveats <<~EOS
    Baton is not signed with an Apple Developer ID; this cask clears the
    quarantine flag on Baton.app so that it opens.

    Open it with:  open -a Baton
    To make plain `claude` follow the active account:  baton install
  EOS
end
