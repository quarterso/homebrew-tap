class QuarterReceipt < Formula
  desc "Sign answers as receipts and verify them offline"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quarterso/receipts/releases/download/v0.3.2/quarter-receipt-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "086737b74d18979f6e3dfd74eff4e03c4f8b985e3bf6509a34801baf80e0d86a"
    end
    on_intel do
      url "https://github.com/quarterso/receipts/releases/download/v0.3.2/quarter-receipt-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "103eab4f8b64b97dd1c1bc29f2ffd52fd553af776702129e40f3fc3531d03b04"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/quarterso/receipts/releases/download/v0.3.2/quarter-receipt-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "670328cbec4af859900c5da1029f051f3b0dd670751832b9ec59d4e25f819dd6"
    end
  end

  def install
    bin.install "quarter-receipt"
  end

  test do
    assert_match "verify", shell_output("#{bin}/quarter-receipt help")
    assert_match(/"key":"\h{64}"/, shell_output("#{bin}/quarter-receipt keygen #{testpath}/key"))
  end
end
