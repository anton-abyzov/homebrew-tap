cask "specwithcode" do
  version "1.1.31"
  sha256 "6b6524cef38d4d32dc007f10fcc9426424d514c52420689bee8235a5c48cc5e1"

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
