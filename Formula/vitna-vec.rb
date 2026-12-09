class VitnaVec < Formula
  desc "Compact 7-file Apache-2.0 Rust mmap binary-quantized IVF + int8/sq4 vector search engine"
  homepage "https://github.com/convexityos/vitna-vec"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-vec/releases/download/v0.1.0/vitna-vec-aarch64-apple-darwin.tar.gz"
      sha256 "a3136ba05af01544ee9e8f553b928f8d092bafcaa7adfb943cabdc8977a2ef40"
    else
      url "https://github.com/convexityos/vitna-vec/releases/download/v0.1.0/vitna-vec-x86_64-apple-darwin.tar.gz"
      sha256 "0f4d8cf649a090019057da1dffb0a407ace4c8093a40fe5e034b176dd18c39b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/convexityos/vitna-vec/releases/download/v0.1.0/vitna-vec-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77825838efa41ce3619123b7c96c94d7b2c0b236087d7dd92202c69339faea56"
    else
      url "https://github.com/convexityos/vitna-vec/releases/download/v0.1.0/vitna-vec-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b52beb9cc107362e22c9c492c7eabf4bc9137b851e7f69a6ffe26d2b08d12b71"
    end
  end

  def install
    bin.install "vitna-vec"
  end

  test do
    assert_match "vitna-vec #{version}", shell_output("#{bin}/vitna-vec --version")
  end
end
