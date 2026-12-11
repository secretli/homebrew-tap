# Written by the release workflow of secretli/cli for v0.22.4; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.4/secretli_v0.22.4_darwin_arm64.tar.gz"
      sha256 "9edc58f7cd05b2b0be65b30e6d6a1de9289c06561e6cd483bbe94dba7b3e9164"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.4/secretli_v0.22.4_darwin_amd64.tar.gz"
      sha256 "c6a6ce931d2b02e15a483ea080a991b7b8e550bcf629d6983c46eab0505dec60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.4/secretli_v0.22.4_linux_arm64.tar.gz"
      sha256 "11ece4d1845260167cc7ac800a09c105af0919e061a3387f23992ccd4c5e3eec"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.4/secretli_v0.22.4_linux_amd64.tar.gz"
      sha256 "a9a04523e77bfffe9ae5d83987ae6d40547606ad952867717963a13e4e4f1b8e"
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
