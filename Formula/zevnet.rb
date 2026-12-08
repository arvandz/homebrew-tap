class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.36.0"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.0/zevnet-0.36.0-aarch64-macos.tar.gz"
      sha256 "7eef99f6fa8a7822f5f8df2a8ed02b049b7cc7b041763af0ce5eb03cab7ef29f"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.0/zevnet-0.36.0-x86_64-macos.tar.gz"
      sha256 "6e244eb48aed6841124a4e5a0a451ccf137d841bf79aff5162b9d7a024c3bd45"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.0/zevnet-0.36.0-aarch64-linux.tar.gz"
      sha256 "5d45f914783f39166b1a1c674789531af165920230df978a09032fe055fe5fc0"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.0/zevnet-0.36.0-x86_64-linux.tar.gz"
      sha256 "d546f652ffb97c50b63f2c7d4e6a100cedbdffb8b1556645ab28b8a632021947"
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
