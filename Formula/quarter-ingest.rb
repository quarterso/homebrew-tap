class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.3/quarter-ingest-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "84b34910315c570a0011c6231bf0bea393ae190548e14f41ff65a616795c4a9a"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.3/quarter-ingest-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "f31797acb77b67c4542446d42e44c23010c4844ef56d68b27c73a8ad1e027ce6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.3/quarter-ingest-v0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a08204a2bf13deb6382505faa11d924bd5712059d85f49568babe1de69d404ca"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
