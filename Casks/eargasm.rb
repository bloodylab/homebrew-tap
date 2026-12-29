cask "eargasm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:          "b04fcf4d98d399abef5c022e5417b1c18a0625c13c2376c2c46c662ffe60fa2c",
         arm64_linux:  "75f4f22f3f96cafa77a4219438bd568c8391e100e6b147a0e1bb6ebc92de360f",
         x86_64_linux: "a3372f26182e6fabe77947649e89eca0536e7d012323393f06073b8b6219cebb"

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
