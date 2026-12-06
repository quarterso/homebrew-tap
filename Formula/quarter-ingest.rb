class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.5/quarter-ingest-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "74b2c51d6512c0468fe1dc60609d896c0c160dcad43b4396707172376ed55aa7"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.5/quarter-ingest-v0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "7a8e0db67d5c539c25e6140471a0504ded7b98c556b071262aba86f5f6db4f99"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.5/quarter-ingest-v0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94a0f2e434330560e2ded7eaf6d6aafe50a951c321d08024611a67d60e74a728"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
