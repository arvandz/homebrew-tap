class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.36.1"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.1/zevnet-0.36.1-aarch64-macos.tar.gz"
      sha256 "ced5b206385a76a1eb20465aa12b5115ec55b0dba8986338e4f7996bf2217ff5"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.1/zevnet-0.36.1-x86_64-macos.tar.gz"
      sha256 "93d49a4254b94175deea287e16d98bf496600012cdfba2660cb6bf2bae506478"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.1/zevnet-0.36.1-aarch64-linux.tar.gz"
      sha256 "72e66202ed27c43933a3eba3da6704cb7ad1c2e02f3482304632ba8bd7d159c0"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.1/zevnet-0.36.1-x86_64-linux.tar.gz"
      sha256 "d347a99ccf5f572e5c93300bffcabf2e6ac2d0e8f20874e7428162b2cedebc19"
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
