class VitnaLocal < Formula
  desc "Single-binary Apache-2.0 Rust web reader, crawler, diff, extract, and offline stdio MCP server"
  homepage "https://vitna.ai/local"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.1/vitna-local-aarch64-apple-darwin.tar.gz"
      sha256 "103caea321f85a35507693c650104998791af17aa82e0606e1c0e3d882cbab0e"
    else
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.1/vitna-local-x86_64-apple-darwin.tar.gz"
      sha256 "5f11b810e42f938bed1c9683e9e819b1943e971f9c8d83459b0f7285e62fdd8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.1/vitna-local-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b73e73f774eb4c18dee9516d6ff858eb708d86810ce82281d5285958f9bb9fe8"
    else
      url "https://github.com/convexityos/vitna-local/releases/download/v0.2.1/vitna-local-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e87bb4d0410395461d3e2f6ba33c2bc90d1de90b8e2ff84fae2df0b0b86b980"
    end
  end

  def install
    bin.install "vitna-local"
  end

  test do
    assert_match "vitna-local #{version}", shell_output("#{bin}/vitna-local --version")
  end
end
