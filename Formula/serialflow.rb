class Serialflow < Formula
  desc "Stream serial data from any machine to the SerialFlow web studio"
  homepage "https://serialflow.app"
  version "0.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.1.1/serialflow-macos-arm"
      sha256 "261920e3210f9248d2bd35b8b84700928d8be28edc09ea78219f5169283233f5"
    else
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.1.1/serialflow-macos-intel"
      sha256 "8cd0ccdce78a79df88b60387b1ab07ad6d9cb92ef85e6745004036e12e1ce2a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.1.1/serialflow-linux-arm64"
      sha256 "1ccc5f24016ad4bb81a5880c87a0d190766455d25e1bd4e1cbd00a55ee0052e2"
    else
      url "https://github.com/Nirosoftware/serialflow-releases/releases/download/v0.1.1/serialflow-linux-x64"
      sha256 "f2b4edce2e0ef48fecdea0ea45114171c33760531f66f32c6726fa9d7238b423"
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
