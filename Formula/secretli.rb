# Written by the release workflow of secretli/cli for v0.22.0; changes here are
# overwritten by the next release. The formula lives in secretli/cli's
# scripts/homebrew-formula.sh.
class Secretli < Formula
  desc "Share secrets encrypted on your machine, with links the web app opens"
  homepage "https://secretli.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.0/secretli_v0.22.0_darwin_arm64.tar.gz"
      sha256 "747537ba3c127fd15a46f5f652762eca4d821fb1502ec01ca6c889f9ab6cc15a"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.0/secretli_v0.22.0_darwin_amd64.tar.gz"
      sha256 "24d7cfa2766bfa8a6aefa3837c4fcf4572d3e2f5783449f8babf0d21cebe8b3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/secretli/cli/releases/download/v0.22.0/secretli_v0.22.0_linux_arm64.tar.gz"
      sha256 "3a399962b06d9318473b11eba2921d77a9df8466279f1794969022e943f031cf"
    end
    on_intel do
      url "https://github.com/secretli/cli/releases/download/v0.22.0/secretli_v0.22.0_linux_amd64.tar.gz"
      sha256 "a5a85d533673aef39240a3e25e34f7dd7defd0f6067f62ea495724bc0edf73ce"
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
