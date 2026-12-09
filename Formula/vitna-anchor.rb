class VitnaAnchor < Formula
  desc "Pure C + CUDA MoE inference engine serving OpenAI and Anthropic APIs locally"
  homepage "https://vitna.ai/anchor"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexityos/vitna-anchor/releases/download/v0.3.0/vitna-anchor-macos-arm64", using: :nounzip
      sha256 "50734ac7e5a7985af2feb0adfba78e46e6a41cdead08c6ac56aa7e30e9112fb6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/convexityos/vitna-anchor/releases/download/v0.3.0/vitna-anchor-linux-x86_64", using: :nounzip
      sha256 "99cfd3bd7a9f7f2d833540e48e33d71e4a16e25081cd8dfe3f9e82d1cd315cab"
    end
  end

  def install
    binary = OS.mac? ? "vitna-anchor-macos-arm64" : "vitna-anchor-linux-x86_64"
    bin.install binary => "vitna-anchor"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/vitna-anchor --help")
  end
end
