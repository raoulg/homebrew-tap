class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612261023"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612261023/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "1a779214f5e47ccd46056f40b4b56187771a336a0752f8d5d9f2e1586ac1e36b"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612261023/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "7c6c3e1d72934414cf2709a71840929452e642c14ed66019dd9f90cc1474fccc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612261023/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1c13eb07db8fad7d3ab1384612c805d7a570dd5e49deba495756d1b88e906c7"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612261023/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df8ad9ec112e82e2e38f06b1bbe691d8b147d438cbc1f6f68fd8b1c8a10bfac8"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
