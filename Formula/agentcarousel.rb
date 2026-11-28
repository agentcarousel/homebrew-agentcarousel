# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.11.0/agentcarousel-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "a71d1aaa529d9c1cf33d44165996c32509edeb8cb989e4e2a063be807d02afc2"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.11.0/agentcarousel-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "4684e11a0075f3af66d2c8852262c5d738137754cf5c435759181e0c44b49115"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.11.0/agentcarousel-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef411bfd06a97acd4ba26a3d0de55a4173ef025fda53592057149033e1c78a70"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.11.0/agentcarousel-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dc802e1f63abb2a4693a0152c67443799511c92785aecf5cdd47cd6a6f197528"
    end
  end

  def install
    bin.install "agentcarousel"
    bin.install_symlink "agentcarousel" => "agc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentcarousel --version")
  end
end
