class Xtam < Formula
  desc "XTAM private artifact registry CLI"
  homepage "https://xtam.ai"
  version "0.1.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xtam-ai/xtam-cli/releases/download/v0.1.0/xtam-0.1.0-darwin-arm64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_ARM64"
    else
      url "https://github.com/xtam-ai/xtam-cli/releases/download/v0.1.0/xtam-0.1.0-darwin-amd64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_AMD64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/xtam-ai/xtam-cli/releases/download/v0.1.0/xtam-0.1.0-linux-arm64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_ARM64"
    else
      url "https://github.com/xtam-ai/xtam-cli/releases/download/v0.1.0/xtam-0.1.0-linux-amd64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_AMD64"
    end
  end

  def install
    bin.install "xtam"
  end

  def post_install
    ohai "Run 'xtam login' to authenticate with your @xtam.ai account"
  end

  test do
    assert_match "xtam", shell_output("#{bin}/xtam version")
  end
end
