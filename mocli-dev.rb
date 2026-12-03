class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "3.2.0-dev.130"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.130/mocli-dev-v3.2.0-dev.130-darwin-arm64.tar.gz"
      sha256 "de6812b6d56ad3d0d90725a58eabc4675acc87ac8553fa25c0fe8ebf1e59f6c7"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.130/mocli-dev-v3.2.0-dev.130-darwin-amd64.tar.gz"
      sha256 "a9a29709b0ea7a55d519f28197af767191e54d46809cdb147c1a1945b7297c75"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.130/mocli-dev-v3.2.0-dev.130-linux-amd64.tar.gz"
        sha256 "4ada70c614fb3ea79d7ae83827d3386ec3019c3de1b47b7cd68eb7c78935dd41"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.130/mocli-dev-v3.2.0-dev.130-linux-386.tar.gz"
        sha256 "6793c06c1544a26a9a952eebcd930007966e7f6a5167a4423eca13d97f05185c"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.130/mocli-dev-v3.2.0-dev.130-linux-arm64.tar.gz"
        sha256 "affee47d98a051020bc81da70b249a19ef71b745d3aa6d63b2396167abb0761e"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.130/mocli-dev-v3.2.0-dev.130-linux-arm.tar.gz"
        sha256 "8c14c2f800603b88cecf71162bb7b44400b6d146482b01707b044ea7d19b7fef"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v3.2.0-dev.130-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v3.2.0-dev.130-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v3.2.0-dev.130-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v3.2.0-dev.130-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v3.2.0-dev.130-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v3.2.0-dev.130-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
