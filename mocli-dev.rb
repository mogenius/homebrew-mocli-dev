class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "3.2.0-dev.127"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.127/mocli-dev-v3.2.0-dev.127-darwin-arm64.tar.gz"
      sha256 "9978ae659edb22a19d359985ac29ee3774e71927d4a5a5fb2d117bac192aef4e"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.127/mocli-dev-v3.2.0-dev.127-darwin-amd64.tar.gz"
      sha256 "9b241262586cd60f59e9039a61a016749858d744b16917e01d081d9d9b873a05"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.127/mocli-dev-v3.2.0-dev.127-linux-amd64.tar.gz"
        sha256 "6148ddc648cc4d75c9045b9d273baceda6c93ffb000996dcfa27827c4867ba96"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.127/mocli-dev-v3.2.0-dev.127-linux-386.tar.gz"
        sha256 "491e7efab437bce123aa05758d5c3636d1c50b6b683f4f040336ee2eb3c0f290"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.127/mocli-dev-v3.2.0-dev.127-linux-arm64.tar.gz"
        sha256 "2af043460ea901d8f57fe4cfd7a52f4b26db533a2a8ecb09376a82f8596dfcce"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.127/mocli-dev-v3.2.0-dev.127-linux-arm.tar.gz"
        sha256 "4665a1f93669a55dc318ac5731467ce49d0f35134760d7f690e6c3c7d448e74e"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v3.2.0-dev.127-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v3.2.0-dev.127-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v3.2.0-dev.127-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v3.2.0-dev.127-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v3.2.0-dev.127-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v3.2.0-dev.127-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
