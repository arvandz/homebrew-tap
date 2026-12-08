class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.35.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.35.0/zev-0.35.0-aarch64-macos.tar.gz"
      sha256 "7104ae4791cf00deb7134902f89b6be32442682f13b287c0270f3b2b64e30c4b"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.35.0/zev-0.35.0-x86_64-macos.tar.gz"
      sha256 "4a5df5e3e711085bf2de2b9d702371e204c7e8f369168ab689f87af21abc1978"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.35.0/zev-0.35.0-aarch64-linux.tar.gz"
      sha256 "0166a3504f4536c9b1d39d90e9716d86f68d3f7611118fa03ea8ec11a4f1cc3b"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.35.0/zev-0.35.0-x86_64-linux.tar.gz"
      sha256 "5707eed49723fa21368969303ef52b2912ae1ff81f246a2f66db379a81aa290e"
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
