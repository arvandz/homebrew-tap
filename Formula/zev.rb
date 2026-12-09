class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.36.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.2/zev-0.36.2-aarch64-macos.tar.gz"
      sha256 "36088c77f0ec49babb58138ba9124f97b9ebbcd39248761ce5605afc4cb37568"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.2/zev-0.36.2-x86_64-macos.tar.gz"
      sha256 "3b815b43029c43ddc70549b423fb4b7f24b05142c41cd0360c82313716370659"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.2/zev-0.36.2-aarch64-linux.tar.gz"
      sha256 "656a6885028e2696cdb72918dc17f20b581daa0e49458bbf723a5086d4d74a37"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.2/zev-0.36.2-x86_64-linux.tar.gz"
      sha256 "ab9f08b02bc313062fdd5f12b4e4f38f378f6e13c7946da89d33716635e3c399"
    end
  end

  def install
    bin.install "zev"
    doc.install Dir["*.md", "*LICENSE*", "NOTICE"]
  end

  test do
    assert_match "zev #{version}", shell_output("#{bin}/zev --version")
  end
end
