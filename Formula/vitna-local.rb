class VitnaLocal < Formula
  desc "Single-binary Apache-2.0 Rust web reader, crawler, diff, extract, local API, and stdio MCP server"
  homepage "https://vitna.ai/local"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.0/vitna-local-aarch64-apple-darwin.tar.gz"
      sha256 "dbd09d5ebf35ed3d052d18e680edecfb62d93659c937196d7c17744f7fca0f1a"
    else
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.0/vitna-local-x86_64-apple-darwin.tar.gz"
      sha256 "5998c2395bf00924fcf126b1d9f886cd0b09eb344695d6ac241b76a089dc5df4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.0/vitna-local-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "587a8477eab5dfe76d5d7c3868b004a3e3d1492bdc14edcb66751de281f0d7fd"
    else
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.0/vitna-local-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c608d32f3fb262b2b4c9312c4d0e1be649de3d201cdada9a4b048e2bb915b07"
    end
  end

  def install
    bin.install "vitna-local"
  end

  test do
    assert_match "vitna-local 0.2.0", shell_output("#{bin}/vitna-local --version")
  end
end