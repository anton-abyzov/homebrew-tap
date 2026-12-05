cask "specwithcode" do
  version "1.1.37"
  sha256 "bf631270f6cd6ae5ed9536127ffd7d304626264ef41da9bcb26ab3b3fd87a84d"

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
