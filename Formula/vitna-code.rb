class VitnaCode < Formula
  desc "Local-first, tamper-evident Rust coding agent with OCI sandboxing and verifiable Merkle receipts"
  homepage "https://github.com/convexityos/vitna-code"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexityos/vitna-code/releases/download/v0.1.0/vitna-code-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c96bf613b59e6e21a665803d8922102980e7f5de1ddbc47eba3ade8e022f5c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-code/releases/download/v0.1.0/vitna-code-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24d9432497ef874ae4d54d946c849c757654f8cd0a904b9d6eb4a358bea4436e"
    else
      url "https://github.com/convexityos/vitna-code/releases/download/v0.1.0/vitna-code-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff07e1837bf5ca8b94731b3de23fedfc1f32db83f272d764ab1dc209485da0d1"
    end
  end

  def install
    bin.install "bin/vitna", "bin/vitna-coded", "bin/vitna-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitna --version")
  end
end
