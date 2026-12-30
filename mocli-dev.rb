class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "4.1.0-dev.141"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.141/mocli-dev-v4.1.0-dev.141-darwin-arm64.tar.gz"
      sha256 "26e05dc5bb349f357c0fb2adec02021d8c8440a1c653096a50d68fd719b64ab8"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.141/mocli-dev-v4.1.0-dev.141-darwin-amd64.tar.gz"
      sha256 "25da9ac91432acfa255ea5611d0b2bf1055c5519f7158051bdc778096f4dc040"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.141/mocli-dev-v4.1.0-dev.141-linux-amd64.tar.gz"
        sha256 "ac03f4c2035b8ee541b333e6d8a61dd32291c73eb7211944f3d6ff00fcc45b4c"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.141/mocli-dev-v4.1.0-dev.141-linux-386.tar.gz"
        sha256 "701303174686515616b78ef516f8a9b4f6a3a01774ca7c30b9525480dd904f58"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.141/mocli-dev-v4.1.0-dev.141-linux-arm64.tar.gz"
        sha256 "00eb52744e92e5911626bc6597893996c07549ce997fc8b438bcceae1e62a9d8"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.141/mocli-dev-v4.1.0-dev.141-linux-arm.tar.gz"
        sha256 "ef538b6faa6cfbf14724192bb052f1aea5868ceddd66f1fd95edb371b4e28c70"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v4.1.0-dev.141-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v4.1.0-dev.141-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v4.1.0-dev.141-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v4.1.0-dev.141-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v4.1.0-dev.141-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v4.1.0-dev.141-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
