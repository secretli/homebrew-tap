# Written by the release workflow of secretli/cli for v0.22.1; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.1/secretli_v0.22.1_darwin_arm64.tar.gz"
      sha256 "a0484c0460554107f2329e56c39fde21edb56a6e04cea206e70cfb1cc05652e1"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.1/secretli_v0.22.1_darwin_amd64.tar.gz"
      sha256 "b8b5d3d179f15f13839cfd29c4d114068f56e5ff2544b6f833c3235aab89dec6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.1/secretli_v0.22.1_linux_arm64.tar.gz"
      sha256 "42173627b164399ab974acd017953626d1f412fee9e636d700a23f96cb2bb52f"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.1/secretli_v0.22.1_linux_amd64.tar.gz"
      sha256 "6dc71a2fb2d32c04b4699b49f0014ae4e54fa03735b1aa5ddf25090003863fbc"
    end
  end

  def install
    bin.install "secretli"
    generate_completions_from_executable(bin/"secretli", "completion")
  end

  test do
    assert_match "secretli v#{version}", shell_output("#{bin}/secretli --version")
  end
end
