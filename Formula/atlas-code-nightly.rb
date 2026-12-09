class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612091704"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091704/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "dbf3873217622f397a49a351403b3b1fe4da012c9c46b279b17e46267220a091"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091704/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "36d87b7e4cdac884ade9700778da1879c543c1d0d536298488fbd97822ee8db3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091704/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "031058c3e3efd13475b7449fe0039dc904dd31fcf2b844da9e5f044bdf40822f"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091704/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d91dc497445c5f13be8ba57953ea8f19e838e4e89cb0b21841974adaa5fbfb13"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
