class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.34.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.34.0/zev-0.34.0-aarch64-macos.tar.gz"
      sha256 "9a31d1f9d0f5bfaf50dcd72e16aff8e853784f9ad78062e755de893a682bff55"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.34.0/zev-0.34.0-x86_64-macos.tar.gz"
      sha256 "04cd665448e0c0db394664732c985ac2732e09a904ab97a0727edd94cfac3fdf"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.34.0/zev-0.34.0-aarch64-linux.tar.gz"
      sha256 "d7668a311abeed1028d35a6929254daa03f94587c61983693eb9771be76a4b78"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.34.0/zev-0.34.0-x86_64-linux.tar.gz"
      sha256 "8f824fed228f39b3ef1710db4fe8022d932df25d7d10242a5b15cf99e810897a"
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
