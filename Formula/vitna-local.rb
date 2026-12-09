class VitnaLocal < Formula
  desc "Single-binary Apache-2.0 Rust web reader, crawler, diff, extract, and offline stdio MCP server"
  homepage "https://vitna.ai/local"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-local/releases/download/v0.3.0/vitna-local-aarch64-apple-darwin.tar.gz"
      sha256 "a64f4de6f832c92e7a32d3b44d09727b27e7d6e73a41407186115e4e3ad5e53a"
    else
      url "https://github.com/convexityos/vitna-local/releases/download/v0.3.0/vitna-local-x86_64-apple-darwin.tar.gz"
      sha256 "47fa91bd7603db677b6c9a2f30eb5255a75a0fd3d5a46baea7c556d64278d9d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-local/releases/download/v0.3.0/vitna-local-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65a2df51500ac20eff00de968b9f3501842e6e2476708d31a87798ed0c693b19"
    else
      url "https://github.com/convexityos/vitna-local/releases/download/v0.3.0/vitna-local-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89330d8b6799c9a270f0c58e3b4fb38ef5718296e63ae5e6ad7d322da924348f"
    end
  end

  def install
    bin.install "vitna-local"
  end

  test do
    assert_match "vitna-local #{version}", shell_output("#{bin}/vitna-local --version")
  end
end
