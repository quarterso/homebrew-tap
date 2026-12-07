class QuarterGuard < Formula
  desc "Check Python, JavaScript and TypeScript code for money mistakes"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/guard/releases/download/v0.3.3/quarter-guard-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "f6124226aac96d9d4f2e253389b1adb5c7b323c3d8dbbd89b77a4f3aa2853c22"
    end
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.3/quarter-guard-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "4cc1efcbe5c7af229f4e660bc9fd54a49cfdca7a1e2c5b05bcd5fc7ce46e961a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/guard/releases/download/v0.3.3/quarter-guard-v0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad7f38da66c2be6fd9746b801dac92c2345a8c8305fdf63a3d96dfc00056380a"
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
