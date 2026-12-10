class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.37.0"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.37.0/zevnet-0.37.0-aarch64-macos.tar.gz"
      sha256 "d76199324918242b28268de7eaab86991db136766f002883f9e8112b0a5a5cc8"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.37.0/zevnet-0.37.0-x86_64-macos.tar.gz"
      sha256 "3378b9d12c5c9b186870e229247502b2fa5002c1d0df9f663260b8baefc50f10"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.37.0/zevnet-0.37.0-aarch64-linux.tar.gz"
      sha256 "5a81558a2a8d53d51c6bc38d1c009c2127209959ea263e2640ef2f6d2f7b9139"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.37.0/zevnet-0.37.0-x86_64-linux.tar.gz"
      sha256 "c831dac119508d6ba2f558620355b6d48d65cc6d5250a588f8b62a52df1925da"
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
