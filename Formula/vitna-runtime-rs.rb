class VitnaRuntimeRs < Formula
  desc "Single-binary Apache-2.0 Rust LLM gateway data plane with offline Ed25519 policy verification"
  homepage "https://github.com/convexityos/vitna-runtime-rs"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-runtime-rs/releases/download/v0.5.0/vitna-runtime-rs-aarch64-apple-darwin.tar.gz"
      sha256 "ac7e5befbfc510e5e457d367610d1cd8165f39de6882ddac6435b3573110e938"
    else
      url "https://github.com/convexityos/vitna-runtime-rs/releases/download/v0.5.0/vitna-runtime-rs-x86_64-apple-darwin.tar.gz"
      sha256 "35304d40c86db76d006e2b0844cfd813fd74dc1760779562d1b4099a4fa14e3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-runtime-rs/releases/download/v0.5.0/vitna-runtime-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99d2f6fcb12ffeba76159224cdf1079b021d69cffc4176121fbbc18c6a311853"
    else
      url "https://github.com/convexityos/vitna-runtime-rs/releases/download/v0.5.0/vitna-runtime-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4edf43b118f20a449640799ddcfeb3b9217098371e5847d2c89109d01cff2b3"
    end
  end

  def install
    bin.install "vitna-runtime-rs"
  end

  test do
    assert_match "vitna-runtime-rs #{version}", shell_output("#{bin}/vitna-runtime-rs --version")
  end
end
