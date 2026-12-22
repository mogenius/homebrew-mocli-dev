class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "4.1.0-dev.140"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.140/mocli-dev-v4.1.0-dev.140-darwin-arm64.tar.gz"
      sha256 "ae54d02dae58aea71278bd24983874521c9ccb16c633357c5eeae99b6850db73"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.140/mocli-dev-v4.1.0-dev.140-darwin-amd64.tar.gz"
      sha256 "fd43cced1fdb699c131e6c7ffb387947bd4f6d03ef605f53f8ed06f2981f844c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.140/mocli-dev-v4.1.0-dev.140-linux-amd64.tar.gz"
        sha256 "83a11fc495c1280375865ab88ef792ba951dea83e35d33f533478726868dbf1c"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.140/mocli-dev-v4.1.0-dev.140-linux-386.tar.gz"
        sha256 "1c6f670014c1897dd30c8a7066a2c19447f07545d00cf6c31b7e2623ea7a64e2"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.140/mocli-dev-v4.1.0-dev.140-linux-arm64.tar.gz"
        sha256 "5d7e8b695b87a9198287e329041681f07eab2f3c26c63bfdd76817c2a47899e5"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.140/mocli-dev-v4.1.0-dev.140-linux-arm.tar.gz"
        sha256 "260847093074b9eb6b6e07dc67bb049d636f3cab3f96924303f0a4ac76ff25e1"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v4.1.0-dev.140-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v4.1.0-dev.140-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v4.1.0-dev.140-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v4.1.0-dev.140-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v4.1.0-dev.140-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v4.1.0-dev.140-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
