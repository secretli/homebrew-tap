# Written by the release workflow of secretli/cli for v0.23.0; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.23.0/secretli_v0.23.0_darwin_arm64.tar.gz"
      sha256 "a1cec2f44506bf46f5a344dac682706a25e28b0843d0c3b2f1a7b58b074a654e"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.23.0/secretli_v0.23.0_darwin_amd64.tar.gz"
      sha256 "4e9fea243278b2188badc5334bc0ea4f29bae1805db81e90ca87b50d322a125d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.23.0/secretli_v0.23.0_linux_arm64.tar.gz"
      sha256 "317371383e685bcfd33f42ba8ee22108c472788ad6380af35807983eb1c70ff3"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.23.0/secretli_v0.23.0_linux_amd64.tar.gz"
      sha256 "c301a43434ba66ca08e3f3c6eddc2ddba04b3b005577dda6edba6aa290fc31f7"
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
