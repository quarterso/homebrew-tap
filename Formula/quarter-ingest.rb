class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.6/quarter-ingest-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "a3a6b5d0b148a714620ffb32368d498034f00dd260c6a40aeea90caf1be8111a"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.6/quarter-ingest-v0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "1a2927cab226c429fba963f7ae12e30f200921c1b6a674cef404bde38da77b0b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.6/quarter-ingest-v0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd7eaae9f28e50d3eb9e2297f6ce7af3488bc3614c94390946479f963bbe7d0a"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
