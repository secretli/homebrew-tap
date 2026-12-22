# Written by the release workflow of secretli/cli for v0.25.0; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.25.0/secretli_v0.25.0_darwin_arm64.tar.gz"
      sha256 "edfefe15c0b890216ed7afa0e913f94b281e3be466f8ad49c9d9689dd8d8d106"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.25.0/secretli_v0.25.0_darwin_amd64.tar.gz"
      sha256 "699b768f05cb6351c215849d67a179fa6b2bfaec840ff6c63ab314e0f774f97d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.25.0/secretli_v0.25.0_linux_arm64.tar.gz"
      sha256 "c6fc6878ad3140bd37b055c93b9a1039bbacbe6a78a8503de3f9503775d2e286"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.25.0/secretli_v0.25.0_linux_amd64.tar.gz"
      sha256 "44d9613c02c416cb1ab1c3a8258f9a6d8dd20fd9f8de70df817053ac7b563a98"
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
