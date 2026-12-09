class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "4.1.0-dev.138"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.138/mocli-dev-v4.1.0-dev.138-darwin-arm64.tar.gz"
      sha256 "5625f2b4d4bb2a27880d3ec40e0058df03c3dabbb0d013c99a3b3537f4e3cb62"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.138/mocli-dev-v4.1.0-dev.138-darwin-amd64.tar.gz"
      sha256 "5ead4186d412afdf89866debad11f9342ce898b6f2bae4a7acd57ef3cb74a05e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.138/mocli-dev-v4.1.0-dev.138-linux-amd64.tar.gz"
        sha256 "686fbd1743c89bc80dd80e1864d88babd66d71657060db1f831d29eed2976b5e"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.138/mocli-dev-v4.1.0-dev.138-linux-386.tar.gz"
        sha256 "31f8da30bef7c0467db8c7cd5ba83e397bb0787a092ef2546ce3020842140203"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.138/mocli-dev-v4.1.0-dev.138-linux-arm64.tar.gz"
        sha256 "b6983de06c3b6a62c94e9a6696aa6d82dc070be8a0bcc0132634d70d2b0a85ce"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.138/mocli-dev-v4.1.0-dev.138-linux-arm.tar.gz"
        sha256 "dca0cf44efd063f04fea8d86c4a3262aeb01df28e604306d14cef5234295ecac"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v4.1.0-dev.138-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v4.1.0-dev.138-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v4.1.0-dev.138-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v4.1.0-dev.138-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v4.1.0-dev.138-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v4.1.0-dev.138-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
