class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.33.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.33.0/zev-0.33.0-aarch64-macos.tar.gz"
      sha256 "d00c1d817606850b9a771520cb1012778e338ed8a6c1ec2c3f7ed0bbe2558aff"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.33.0/zev-0.33.0-x86_64-macos.tar.gz"
      sha256 "9918631a1bc3cd3d18ceb12e11834d32f61c6abd47658e3027578b3c6af78145"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.33.0/zev-0.33.0-aarch64-linux.tar.gz"
      sha256 "2fb028cd1cf551f16266da43fdab875f4e3c4814d7dceda9242db54f6c356538"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.33.0/zev-0.33.0-x86_64-linux.tar.gz"
      sha256 "d94d167b364a048be262da0968e1e8de591e11cfbcf1b141dfd2639b32e40f74"
    end
  end

  def install
    bin.install "zev"
    bin.install_symlink "zev" => "zevnet"
    doc.install Dir["*.md", "*LICENSE*", "NOTICE"]
  end

  test do
    assert_match "zev #{version}", shell_output("#{bin}/zev --version")
  end
end
