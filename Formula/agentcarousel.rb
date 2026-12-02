# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.1/agentcarousel-v0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "ee4feb05f9437fb0133614c23e161ac44121886292e8a6d5b655b890649962bc"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.1/agentcarousel-v0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "383d933c89d9c8ef37d0d44f9ce65e4726d699fb7b02dc5b61692e2b1d87b391"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.1/agentcarousel-v0.14.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ffa8c4afea979fc56a3f7234ba88386967452a6c878b7cbe6d3a908b3634150"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.1/agentcarousel-v0.14.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c105f46819cb333c1ca025d7c9387263f8198cc240f73e5bb2fa229e036525b5"
    end
  end

  def install
    bin.install "agc"
    bin.install_symlink "agc" => "agentcarousel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agc --version")
  end
end
