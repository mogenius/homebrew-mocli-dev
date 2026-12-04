class MocliDev < Formula
  desc "View your mogenius account in style from your CLI environment! [dev]"
  homepage "https://www.mogenius.com"
  
  version "3.2.0-dev.133"
  license "MIT"

  test do
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.133/mocli-dev-v3.2.0-dev.133-darwin-arm64.tar.gz"
      sha256 "85ac399df22757359d87691f66624af4a5d46ef88e6ccbb0e456803c5546dbb1"
    elsif Hardware::CPU.intel?
      url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.133/mocli-dev-v3.2.0-dev.133-darwin-amd64.tar.gz"
      sha256 "063a5d0f1ebe718afdadc8ea04f7ef46639a3ff52a38cf81229e08de30db2616"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.133/mocli-dev-v3.2.0-dev.133-linux-amd64.tar.gz"
        sha256 "655c1cec9932ea7437e1bfa75f853e2cce6143fe5af2d3fef7bc03ed8b532da0"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.133/mocli-dev-v3.2.0-dev.133-linux-386.tar.gz"
        sha256 "119dc53910930f13409cf4219dc4bc2101f1d30368744d8b6c3470c774bc029a"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.133/mocli-dev-v3.2.0-dev.133-linux-arm64.tar.gz"
        sha256 "11afc3d8ff86dad27548e09aa7cd4933feb827a4006b352d3a9496e82eed8e49"
      else
        url "https://github.com/mogenius/homebrew-mocli-dev/releases/download/v3.2.0-dev.133/mocli-dev-v3.2.0-dev.133-linux-arm.tar.gz"
        sha256 "155db9f14841d923dc6e5a810c3a6e2b93d48ea597a1fa171288ed90b5a203ec"
      end
    end
  end
  
  def install
  if OS.mac?
    if Hardware::CPU.arm?
      # Installation steps for macOS ARM64
      bin.install "mocli-dev-v3.2.0-dev.133-darwin-arm64" => "mocli-dev"
    elsif Hardware::CPU.intel?
      # Installation steps for macOS AMD64
      bin.install "mocli-dev-v3.2.0-dev.133-darwin-amd64" => "mocli-dev"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux AMD64
        bin.install "mocli-dev-v3.2.0-dev.133-linux-amd64" => "mocli-dev"
      else
        # Installation steps for Linux 386
        bin.install "mocli-dev-v3.2.0-dev.133-linux-386" => "mocli-dev"
      end
    elsif Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        # Installation steps for Linux ARM64
        bin.install "mocli-dev-v3.2.0-dev.133-linux-arm64" => "mocli-dev"
      else
        # Installation steps for Linux ARM
        bin.install "mocli-dev-v3.2.0-dev.133-linux-arm" => "mocli-dev"
      end
    end
  end
end
end
