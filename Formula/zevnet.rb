class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.39.0"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.39.0/zevnet-0.39.0-aarch64-macos.tar.gz"
      sha256 "3a5d2f0c6e8c534a3c97e2b2d75ce156b7f3314364908e325e1c9ab02bae1b47"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.39.0/zevnet-0.39.0-x86_64-macos.tar.gz"
      sha256 "d77d5d2a2da34cf7efa1ce9965e442ed6c739d65a9b4c58424c8ddcf05d8568d"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.39.0/zevnet-0.39.0-aarch64-linux.tar.gz"
      sha256 "bb019b885ab6e8d8a103ad077097d51890d984431ca666cb3758d42f7bb52f57"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.39.0/zevnet-0.39.0-x86_64-linux.tar.gz"
      sha256 "d37c603df201881b101228056a58229ec9e444dd9cac39ae6fc7996f55cbb8f5"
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
