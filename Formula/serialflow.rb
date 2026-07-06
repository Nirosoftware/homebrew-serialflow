class Serialflow < Formula
  desc "Stream serial data from any machine to the SerialFlow web studio"
  homepage "https://serialflow.app"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.4.0/serialflow-macos-arm"
      sha256 "96c94fc96aaf15ab803d487035d6bdcc123b1877ef8c0567665da92031f8f71f"
    else
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.4.0/serialflow-macos-intel"
      sha256 "d5979ecaddd28717d795cec1da8314f6e2ea50c371b0c3448c122ec9e0b3dec3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.4.0/serialflow-linux-arm64"
      sha256 "84ae10e4a8dae3c48d4dbd695114541c44fe1a17b4a7d51884ac92476ad05ef1"
    else
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.4.0/serialflow-linux-x64"
      sha256 "f4b97b21191c4b38227ab3b5888f30562ea20f8a3e67ac307ad35c926c090849"
    end
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "serialflow-macos-arm" : "serialflow-macos-intel"
    else
      Hardware::CPU.arm? ? "serialflow-linux-arm64" : "serialflow-linux-x64"
    end

    chmod 0o755, binary_name
    bin.install binary_name => "serialflow"
  end

  test do
    system "#{bin}/serialflow", "--version"
  end
end
