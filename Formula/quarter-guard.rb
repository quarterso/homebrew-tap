class QuarterGuard < Formula
  desc "Check Python, JavaScript and TypeScript code for money mistakes"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/guard/releases/download/v0.3.0/quarter-guard-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "3cc2afe6f1de022384c90d650bf43e7b5f65c08de4ea4da2a6adeb32df6c30c6"
    end
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.0/quarter-guard-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "d3797f658bf03dee688f96073c2f95fcf75c248df44488dbf15bb220514e039a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.0/quarter-guard-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41278c9c748e2dd623daa7f7e28c2d979d2b449014a9e0c6c67e89c98ca5f799"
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
