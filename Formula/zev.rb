class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.36.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.1/zev-0.36.1-aarch64-macos.tar.gz"
      sha256 "416fcb14dcbe7fdc29dd5aca8d1ea191999392d5eff201cb831c4c963d8539f3"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.1/zev-0.36.1-x86_64-macos.tar.gz"
      sha256 "c44dfce6efdd0993d31d306243c04cbcd7e15af4fc8f3c88f4809050dab16236"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.1/zev-0.36.1-aarch64-linux.tar.gz"
      sha256 "c0b26167433b8447ac0262b1c34db483f5c2210b94a8ebfd01d24db9f82d14bb"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.1/zev-0.36.1-x86_64-linux.tar.gz"
      sha256 "b05c1a924204d391d1e790096018e3419417a5aabd6c0dcd77aa00684558ad21"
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
