cask "specwithcode" do
  version "1.1.41"
  sha256 "15dc0f09c518bbbd15b8d019ef8ae2afb6cd4fef8c87e84daee7c66890d581db"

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
