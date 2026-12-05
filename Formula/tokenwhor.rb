class Tokenwhor < Formula
  desc "Local-first AI coding token usage tracker (CLI and TUI)"
  homepage "https://github.com/puri-adityakumar/tokenwhor"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/puri-adityakumar/tokenwhor/releases/download/v#{version}/tokenwhor-cli-macos-arm64.tar.gz"
      sha256 "6bee876bf614eef814f6a73a6c000a8bc6fd630333ad220e0ece59e8382abf9d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/puri-adityakumar/tokenwhor/releases/download/v#{version}/tokenwhor-cli-linux-x86_64.tar.gz"
      sha256 "f6050ddaa3e38c2f2404e07d9df25153ded2c61b21ad7d7c9c1228daa63d24ca"
    end
  end

  def install
    bin.install "tokenwhor-rs"
  end

  test do
    assert_match "tokenwhor-rs #{version}", shell_output("#{bin}/tokenwhor-rs --version")
  end
end
