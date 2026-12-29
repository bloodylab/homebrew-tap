cask "eargasm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:          "d9f7b8e5ade8b47329b874660fb5a676eccf5f6567513f9f8f89b24a4ac90d05",
         arm64_linux:  "87c441f59f5389bda5aeb2e49fb83c18f05552c461380d5520357c414999cdb1",
         x86_64_linux: "551b8b2ed2b4af05d98392ff7522ea05f099a79785db588a7dffeb84ae2de51e"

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
