class QuarterGuard < Formula
  desc "Check Python, JavaScript and TypeScript code for money mistakes"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/guard/releases/download/v0.3.2/quarter-guard-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "9f915dbf0a9dac26d5a2ac9c2da770e803ebd05c9f5a3effe159f3fa5eabc3a8"
    end
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.2/quarter-guard-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "3c578bc535e55f8e2082b87ef4a1bf82be77795795eebcaea5c5ff98c26cf305"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.2/quarter-guard-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "785fe724603bcb42c397934e5e7ce743d755ca88ad4b7b7f4a1d63aad797e49b"
    end
  end

  def install
    bin.install "quarter-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarter-guard --version")
    # Money read through a float trips rule C1; guard then exits 1.
    (testpath/"bad.py").write "amount = float(data[\"amount\"])\n"
    shell_output("#{bin}/quarter-guard check #{testpath}/bad.py", 1)
  end
end
