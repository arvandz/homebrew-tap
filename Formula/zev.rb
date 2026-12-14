class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.39.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.39.0/zev-0.39.0-aarch64-macos.tar.gz"
      sha256 "940df50c85fc10e9bc956ec7a98810a549f869f349bf47150ef004135c290d93"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.39.0/zev-0.39.0-x86_64-macos.tar.gz"
      sha256 "5e8e6ae2aa09e77af0fa4f7505b37155f390c723b5b0986eb8cd754b6e1c16b4"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.39.0/zev-0.39.0-aarch64-linux.tar.gz"
      sha256 "ad8379352b999d1137563670da85771cb7b00b410c5827bba930f483e3c2f4cb"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.39.0/zev-0.39.0-x86_64-linux.tar.gz"
      sha256 "35983007f94511d013024e15cd97787529830058a95639cff5dea95c14e20414"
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
