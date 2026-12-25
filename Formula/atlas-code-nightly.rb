class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612251238"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612251238/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "684d71595fc7b84455be9fe6fa28aa0695e965b71d80bc865f76e9fd6c92f8db"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612251238/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "670254ee1ee7145b29cf7092870adc774f2616327e6aa9c5ba306991fa45f46e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612251238/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a899275d436c7e0a6e4a9165f3f91832b19f3679f46247824e1122c75cf47180"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612251238/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "085d8113dafbebb1c95f4ac2ea2791ce0e64a4a2c4b1b36a3ba27b7f2f7c7fb1"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
