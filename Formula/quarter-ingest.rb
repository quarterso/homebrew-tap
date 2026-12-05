class QuarterIngest < Formula
  desc "Read bank and payment exports into records that cite their source line"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.2/quarter-ingest-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "b7d62e711ff5ab2969b56d4b945f74e978057e32ba1d57223d6d3136e666ac19"
    end
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.2/quarter-ingest-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "83b4a4e68f4ccfee92e5eca6388ecf986c520105c41023397151f80db83ccaad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/ingest/releases/download/v0.3.2/quarter-ingest-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9f3edd995488c6ec9a449f172b9b72bb229c4e37513c8e4b913efe57afeb6e1"
    end
  end

  def install
    bin.install "quarter-ingest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-ingest --version")
  end
end
