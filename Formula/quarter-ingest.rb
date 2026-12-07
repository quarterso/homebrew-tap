class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.8/quarter-ingest-v0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "2cac71c363077bf42877c60da2e01df5961c2a7f8dca38612aa9bfe2644e55b9"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.8/quarter-ingest-v0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "ee49cda9dd84756df30d99afd7b8e76ffa7af5c67aef4d997a5155b7249abc4a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.8/quarter-ingest-v0.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2a402a74d4e5b07866a57f2e1f8cee84f094f93b2918ac780fa5332e84969b8"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
