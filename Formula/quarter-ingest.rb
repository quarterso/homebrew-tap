class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.11/quarter-ingest-v0.3.11-aarch64-apple-darwin.tar.gz"
      sha256 "2c88103581fa2f08ad247cf0250214ef3d64460143e207b7dd3da93d5c1275e5"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.11/quarter-ingest-v0.3.11-x86_64-apple-darwin.tar.gz"
      sha256 "e66b1e869949a084a8471abb81534eaa94cc588417bb5813f9171be67ac3c8f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.11/quarter-ingest-v0.3.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a370045a2621ad3185f689744e9a240f61912258ed7d0991ef08316e1211a4a"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
