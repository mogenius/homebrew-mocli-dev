class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "3.3.0-dev.136"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.3.0-dev.136/mocli-dev-v3.3.0-dev.136-darwin-arm64.tar.gz"
      sha256 "2a0e77647ef063a7956211f7e65df7e03a43e952551bf535012657ef36fdee8e"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.3.0-dev.136/mocli-dev-v3.3.0-dev.136-darwin-amd64.tar.gz"
      sha256 "e866361fcd517c7117daa91509446e6fbfd4d802a0a7422fdfb2bc7261c3fac5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.3.0-dev.136/mocli-dev-v3.3.0-dev.136-linux-amd64.tar.gz"
        sha256 "f081d31e66d42676adc8cec14c5e23cf8a954f74c6813fbad73d17880e1905ec"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.3.0-dev.136/mocli-dev-v3.3.0-dev.136-linux-386.tar.gz"
        sha256 "2bd1cc0f4e64e571959c7dd6fffb13838ad6c4c2196f31e6b10d4cbe4ebbef02"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.3.0-dev.136/mocli-dev-v3.3.0-dev.136-linux-arm64.tar.gz"
        sha256 "84ce4e25003171f6164498eafe6a1377bbb0bc958c85663b3a47ccf6614bf544"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.3.0-dev.136/mocli-dev-v3.3.0-dev.136-linux-arm.tar.gz"
        sha256 "30d0305837ae0517e01a171af3b50c8965b878e54292058c4d85bb9b971f3ef3"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v3.3.0-dev.136-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v3.3.0-dev.136-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v3.3.0-dev.136-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v3.3.0-dev.136-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v3.3.0-dev.136-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v3.3.0-dev.136-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
