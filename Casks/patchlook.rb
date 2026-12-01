cask "patchlook" do
  version "0.1.9"
  sha256 "f4bcd17a9a16090ba77253f85f075b0c2a79285f8f113560ecccc964eaa69a63"

  url "https://github.com/worldtheater/patchlook/releases/download/v#{version}/patchlook-#{version}-darwin-arm64.zip"
  name "Patchlook"
  desc "Native Git diff and history viewer"
  homepage "https://github.com/worldtheater/patchlook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "git"
  depends_on macos: :sequoia

  app "Patchlook.app"

  zap trash: "~/Library/Application Support/patchlook"
end
