class Serialflow < Formula
  desc "Stream serial data from any machine to the SerialFlow web studio"
  homepage "https://serialflow.app"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.2.0/serialflow-macos-arm"
      sha256 "a2537a45685d42f5687e4985dcc10f4fb7dd8fb25592cc6ab8197cc022272cd5"
    else
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.2.0/serialflow-macos-intel"
      sha256 "aeafbd220b096a30ddd4d33b0bb5f594d1fd3c4da0a67df3a83a7350a76b7b8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.2.0/serialflow-linux-arm64"
      sha256 "8722ff865e4faaf0e804796195e7ac77cccf8aeeea24b48162d3bd5c6f8a0412"
    else
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.2.0/serialflow-linux-x64"
      sha256 "15895ee23358151e83c706f1733bd4a6432ed190d02f5caeba7e8795076d1bb2"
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
