# Written by the release workflow of secretli/cli for v0.24.0; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.24.0/secretli_v0.24.0_darwin_arm64.tar.gz"
      sha256 "ff378f2c70cf360342b91908496eccbcf2aadc38e5e1b6f4aa2b28c12fae4141"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.24.0/secretli_v0.24.0_darwin_amd64.tar.gz"
      sha256 "3dffdfd2b4c09bb15b75d85ac637235532037a5da030ed2bd92e724bc0273df8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.24.0/secretli_v0.24.0_linux_arm64.tar.gz"
      sha256 "a37ff66945edf83ca1cd453457176b0a2e5fc5df5a5021b85130c4c905bbcbaa"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.24.0/secretli_v0.24.0_linux_amd64.tar.gz"
      sha256 "aad6952ddc81b11ae412a544eac8745801feaabd6d09e92b8d740953ebc0b4bd"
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
