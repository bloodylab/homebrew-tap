cask "eargasm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:          "6d40ca73cb52525e8cc57aac053cf7cb597434b9fa6982e3c4d3d53a12b2f34a",
         arm64_linux:  "b121e53b9a77e04a9a079b8d762869b485bea4f1a5ff5febf78775b10dc6aada",
         x86_64_linux: "cec40708b8d8d4c90705e1fd292f4e66461262a25d265aec1d81b7033a415335"

  on_macos do
    url "https://github.com/bloodylab/eargasm/releases/download/v#{version}/Eargasm-macos-arm64.zip"

    depends_on arch: :arm64
    depends_on macos: :sequoia

    app "Eargasm.app"
    binary "#{appdir}/Eargasm.app/Contents/MacOS/Eargasm", target: "eargasm"

    uninstall quit: "local.eargasm.player"
  end
  on_linux do
    url "https://github.com/bloodylab/eargasm/releases/download/v#{version}/Eargasm-linux-#{arch}.tar.gz"

    binary "Eargasm-linux-#{arch}/eargasm"
  end

  name "Eargasm"
  desc "Music player with synced lyrics and audio visualizations"
  homepage "https://github.com/bloodylab/eargasm"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on formula: "ffmpeg"
  depends_on formula: "yt-dlp"
end
