class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.9/quarter-ingest-v0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "96b0e553fd547b46239174edaef85c2dcb93a3b9a0bda48ab32fee14a492f13c"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.9/quarter-ingest-v0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "beb195212f43f8f9dd77bd39138d4a6bb3d1ee6f8696482e014c813cfd8b1d21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.9/quarter-ingest-v0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7455ce3bb201b481f9eb41f615953727147b19070d5528a57e359a4cffdf871"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
