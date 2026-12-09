class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.10/quarter-ingest-v0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "06c7eb85de4d63d7ff6a839a5954d71f05d27428d818cb01dd76412e3dc3eb2c"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.10/quarter-ingest-v0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "2fa1085baeff9f17dd43ac67aca86542631697937123d30a001138a73d915df9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.10/quarter-ingest-v0.3.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "130d2849ca5675139057baed1643b465ff799e285c1d38d6594b4607d3d1f276"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
