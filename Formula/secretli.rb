# Written by the release workflow of secretli/cli for v0.22.3; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.3/secretli_v0.22.3_darwin_arm64.tar.gz"
      sha256 "3696a63cf40451d992b2050dbf78a0a01ea2d3ef6eb05806c70c9b5c28ccd952"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.3/secretli_v0.22.3_darwin_amd64.tar.gz"
      sha256 "e88fb27eb498c15165ed31c1107aef5924e7855695f190f04a506f4d0317568b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.3/secretli_v0.22.3_linux_arm64.tar.gz"
      sha256 "ee9eb8c7e85d269a78bbde0028ccc871f2099d3a5328ae53f01ba323c5870475"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.3/secretli_v0.22.3_linux_amd64.tar.gz"
      sha256 "ffc085a8135252a67cdd7397be960e53af23afd598a255c506ceedf696507a47"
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
