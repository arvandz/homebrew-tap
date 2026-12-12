class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.38.0"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.0/zevnet-0.38.0-aarch64-macos.tar.gz"
      sha256 "b01f64cf5c4c0a395ff257e34eab3e534d0d6214251b20699692d1a64a83b689"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.0/zevnet-0.38.0-x86_64-macos.tar.gz"
      sha256 "ecbdc286a0990129b31cf7b1bd8095f4564d56cef9552c7cccf4c2698931231d"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.0/zevnet-0.38.0-aarch64-linux.tar.gz"
      sha256 "5eb92307f7a470f5b1ec82905e454934c45f33e1a0af0bc851e2831073fe0f18"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.0/zevnet-0.38.0-x86_64-linux.tar.gz"
      sha256 "fb0300f0cc35e376bf999940bda03fb8982d9514066da8f5c65bf88bdd561cd3"
    end
  end

  def install
    bin.install "zevnet"
    bin.install "zevnet.minisig"
    doc.install "LICENSE"
  end

  test do
    assert_match "zevnet #{version}", shell_output("#{bin}/zevnet --version")
  end
end
