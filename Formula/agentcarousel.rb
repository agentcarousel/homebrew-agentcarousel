# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.0/agentcarousel-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "9594fd0dd002b87a761e9699835031d6b773a7a5b2a4b2f02b237a71a410871f"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.0/agentcarousel-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "6906af195526ca3149756a00bc164cfa3585a6eb17d0bd551b2aa3c73dd453f4"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.0/agentcarousel-v0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a7414abb7e961cc66fc6885f62d799177a3930a7e7df0dce7d36f048072731a"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.0/agentcarousel-v0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d913ac14bcd5efe94d3d225a761dd795207ef0a4590b00a7cf3669ab1f7a718a"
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
