# Written by the release workflow of secretli/cli for v0.22.2; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.2/secretli_v0.22.2_darwin_arm64.tar.gz"
      sha256 "b7bbd3d45ceb9869d681a5cdbe2db4f96588e6a0976cc119d1651012494341cb"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.2/secretli_v0.22.2_darwin_amd64.tar.gz"
      sha256 "fed66c8de8390dea9dd0d65b9c8cad8247ebd55ac0b093754fe188fc170c16e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.2/secretli_v0.22.2_linux_arm64.tar.gz"
      sha256 "915cb16a978558028642a5268bda1d7cd0b35a3d18a561e695b3fcf30ec6e8bc"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.2/secretli_v0.22.2_linux_amd64.tar.gz"
      sha256 "f6518608a8d15ace32d37f8f4d43ab865cad77f5ddfe5d01d27999f1157d4f78"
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
