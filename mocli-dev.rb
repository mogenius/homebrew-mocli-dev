class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "3.2.0-dev.128"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.128/mocli-dev-v3.2.0-dev.128-darwin-arm64.tar.gz"
      sha256 "77530c1fc1d8880fffd635c6514249897c7669981c91455e9dcfd9a28f80861c"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.128/mocli-dev-v3.2.0-dev.128-darwin-amd64.tar.gz"
      sha256 "b6bdec9b82ae1ce0cf4e1d8d457b9557b7c4c1d5db862aab52a70ee75e977ab1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.128/mocli-dev-v3.2.0-dev.128-linux-amd64.tar.gz"
        sha256 "8f40fd04b116b4e40bbdd59cadbdad3b39fd9db92c1233ff4db3ee04b17dab01"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.128/mocli-dev-v3.2.0-dev.128-linux-386.tar.gz"
        sha256 "b60e6b57db615a9d36db5d9831bc7cf8c558366bd0aa0cdb78fd4ae8f8ce4c6b"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.128/mocli-dev-v3.2.0-dev.128-linux-arm64.tar.gz"
        sha256 "d7279b32063ec95dadcbe95b0fdbe5b70004401ea7faf3fd582b185aea529876"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.128/mocli-dev-v3.2.0-dev.128-linux-arm.tar.gz"
        sha256 "37e94c3cc968dd0869a909d8587db8dae9774b2628abf4d8ce7d875e137e549b"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v3.2.0-dev.128-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v3.2.0-dev.128-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v3.2.0-dev.128-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v3.2.0-dev.128-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v3.2.0-dev.128-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v3.2.0-dev.128-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
