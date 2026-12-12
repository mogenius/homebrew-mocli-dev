class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "4.1.0-dev.139"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.139/mocli-dev-v4.1.0-dev.139-darwin-arm64.tar.gz"
      sha256 "1a9a3a6d9c2171119dc68d59826996df6ad52e633930a50d153c5d20977a8bc3"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.139/mocli-dev-v4.1.0-dev.139-darwin-amd64.tar.gz"
      sha256 "f146480977ed4ad4a32cc09cf14b62393b5c54654b2c8df523fa3513a0b0c840"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.139/mocli-dev-v4.1.0-dev.139-linux-amd64.tar.gz"
        sha256 "5f7056ff79803c30c87f53112c836fc948ae0f02741ae0c20fe1bfacb21f7d17"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.139/mocli-dev-v4.1.0-dev.139-linux-386.tar.gz"
        sha256 "957db320504935690e60ffbd7283db2c10d19ade0631de9fa6f37d1096c819ca"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.139/mocli-dev-v4.1.0-dev.139-linux-arm64.tar.gz"
        sha256 "061b261d0098df0df1b66a4e5b9b38ba723ad036aad573213cd421d50b0a4ee5"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v4.1.0-dev.139/mocli-dev-v4.1.0-dev.139-linux-arm.tar.gz"
        sha256 "a9035a550df9b424ac0764cdb01c5f11a9f52aa7fbfed24aa83eac36056b8551"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v4.1.0-dev.139-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v4.1.0-dev.139-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v4.1.0-dev.139-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v4.1.0-dev.139-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v4.1.0-dev.139-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v4.1.0-dev.139-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
