class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.12/quarter-ingest-v0.3.12-aarch64-apple-darwin.tar.gz"
      sha256 "6464a951cc721e560341ed9107cf5e3de06fe2cf074430219f6edb9cfea81a0d"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.12/quarter-ingest-v0.3.12-x86_64-apple-darwin.tar.gz"
      sha256 "c6c67aa68ac786235e04cc27a8400c1a9c09085deef8fcd2d347ac8b97700817"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.12/quarter-ingest-v0.3.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76d1a69a5814e84bfc193050500e9edc2f7d0b9de0d444b3dbbfb447f9b1631b"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
