class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.37.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.37.0/zev-0.37.0-aarch64-macos.tar.gz"
      sha256 "eab06a59565576dd8c80a75d9f408ced409fa726fa59ccaf028f676b44c73dde"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.37.0/zev-0.37.0-x86_64-macos.tar.gz"
      sha256 "c6f6c101f961f75ea9f1387f49b74f8e077b0ac3e779dad597816afc1a1b6717"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.37.0/zev-0.37.0-aarch64-linux.tar.gz"
      sha256 "e72bb9d928fa6e4ecfa8807df993051c826be154dc623354ba8ac00b76a705c7"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.37.0/zev-0.37.0-x86_64-linux.tar.gz"
      sha256 "6162f50635f5fcf899d3d1a0c2c6f0ce93c1a45b887d0141bf72295049bf3a04"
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
