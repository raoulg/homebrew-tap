class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612281318"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612281318/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "6d859a3947edb545cea2ad4bb7c5e45839b166ed84d72cd401944cd6d821f9bf"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612281318/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "9a1b2b97b0d870774a273c28d93776ecb5f06b023709d7294586e3cbe62387fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612281318/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45dae2b4aa458b800c8d8095129a4a81ac8b29299f2469e22a1531e442a5e920"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612281318/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "021085451ac4468f5cdaa2aac7e7bb5a9d188a0d9c7619a1b800e02c852ac60e"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
