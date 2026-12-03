class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "3.2.0-dev.129"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.129/mocli-dev-v3.2.0-dev.129-darwin-arm64.tar.gz"
      sha256 "e7404385678e4f0a2f96ac714cce06063a60c61969c288b71f0100155ab396c4"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.129/mocli-dev-v3.2.0-dev.129-darwin-amd64.tar.gz"
      sha256 "f5c53d9ae2830f5738b8d77e83f9e0325c6141b54f621c684d740b17641e1369"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.129/mocli-dev-v3.2.0-dev.129-linux-amd64.tar.gz"
        sha256 "a9395cfa7785e9b433bcd62997e875c7336b26f6ff53fd497437f7c8736b2df0"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.129/mocli-dev-v3.2.0-dev.129-linux-386.tar.gz"
        sha256 "3e2302dd1d048b9f549b03881b54c3315ecec6ab58ea8147e743817b7976474a"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.129/mocli-dev-v3.2.0-dev.129-linux-arm64.tar.gz"
        sha256 "a77390555411e36c810aa01d3994be0eb53fa3a7e42dbbac79101b7ced5bda94"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.129/mocli-dev-v3.2.0-dev.129-linux-arm.tar.gz"
        sha256 "caf8cba4f0189d3a8a0dc86fcfede04891d34d5a31643e1bf1b00f96fa843aed"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v3.2.0-dev.129-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v3.2.0-dev.129-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v3.2.0-dev.129-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v3.2.0-dev.129-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v3.2.0-dev.129-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v3.2.0-dev.129-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
