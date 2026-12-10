cask "specwithcode" do
  version "1.1.67"
  sha256 "a77d40f7ebf1782c45dfa6d2c4f53b96c8bb9c32f2c5661377fb4b091925c885"

  url "https://github.com/anton-abyzov/specwithcode/releases/download/v#{version}/SpecWithCode-#{version}-arm64.dmg",
      verified: "github.com/anton-abyzov/specwithcode/"
  name "SpecWithCode"
  desc "Desktop workbench for coding agents such as Claude Code, Codex and Copilot"
  homepage "https://specwithcode.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "SpecWithCode.app"
end
