class QuarterGuard < Formula
  desc "Check Python, JavaScript and TypeScript code for money mistakes"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/guard/releases/download/v0.3.1/quarter-guard-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "5d21eafb62c50b5bc408aae9c9fb1743cdf9c7e9a6365412cbcb1e3df61acf8d"
    end
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.1/quarter-guard-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "3006908ec48de7f48c220036848a7bf90458150d09e84f468991447164a0d0f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.1/quarter-guard-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c636b660ecb09fa4f752ef4e7579bbfb4d0c52d93eb5c6d23f047e75e38efec5"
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
