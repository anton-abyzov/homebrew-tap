cask "specwithcode" do
  version "1.1.28"
  sha256 "4d0b9d68a7d36876d5b939cb227cfca0057277b2af76c4b33d2bc1ebe71cdcb9"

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
  depends_on macos: ">= :ventura"

  app "SpecWithCode.app"
end
