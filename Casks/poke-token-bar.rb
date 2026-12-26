# Fork build of PokeTokenBar, installed on the fork owner's Mac.
# .github/workflows/fork-release.yml rewrites `version` and `sha256` after each release.
# No `zap` stanza on purpose: no brew command may delete the save folder.
cask "poke-token-bar" do
  version "2.5.8,4.2"
  sha256 "7e2332d298bebf8a64a2a0c2f41cdad9b89a72d93263d7bf506db97121e0dd09"

  url "https://github.com/y0natancohen/PokeTokenBar/releases/download/fork-v#{version.csv.first}-#{version.csv.second}/PokeTokenBar.zip"
  name "PokeTokenBar"
  desc "Menu bar app turning AI coding token usage into a growing Pokemon (fork build)"
  homepage "https://github.com/y0natancohen/PokeTokenBar"

  app "PokeTokenBar.app"

  # Same as upstream's cask: the app is self-signed, not notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/PokeTokenBar.app"],
                   sudo: false
  end
end
