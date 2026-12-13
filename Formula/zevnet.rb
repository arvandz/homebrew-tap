class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.38.1"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.1/zevnet-0.38.1-aarch64-macos.tar.gz"
      sha256 "ca4f504854f4ece9d5498f497c371683edf8ab51e9b4688711246ea63e71566a"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.1/zevnet-0.38.1-x86_64-macos.tar.gz"
      sha256 "8296bfcbc3fffde107e35afb69f1884a04d3fe3396be3ebf24c69649971a5840"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.1/zevnet-0.38.1-aarch64-linux.tar.gz"
      sha256 "46a49bb67a6903bad6bf104b53f1f29343de8ca12afae544d3045e02bdb18452"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.1/zevnet-0.38.1-x86_64-linux.tar.gz"
      sha256 "f12440cf08a25881d93a96cb755271e4b10170ac412476d407b2c76580367eca"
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
