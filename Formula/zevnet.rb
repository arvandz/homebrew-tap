class Zevnet < Formula
  desc "zevnet: a faster, steadier connection, smart DNS, proxies and private team networks"
  homepage "https://zaryn.xyz"
  version "0.36.2"
  license :cannot_represent

  depends_on "arvandz/tap/zev"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.2/zevnet-0.36.2-aarch64-macos.tar.gz"
      sha256 "085b9dff6e718aa3a199b14d7c8208ffd9ff9f19c600725cbc3f80ca40dbaf6c"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.2/zevnet-0.36.2-x86_64-macos.tar.gz"
      sha256 "158492e57618e697372f816209fa06769886d8e1d4ad527139a1c9c70c0470fc"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.2/zevnet-0.36.2-aarch64-linux.tar.gz"
      sha256 "1f2253210f612943a651ef38733314bef5ddb89b2fb97ec78bc7b9e0aae3b788"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.2/zevnet-0.36.2-x86_64-linux.tar.gz"
      sha256 "353ac2f41aefe78f5e8737ec4cf2cc913cb54da6d9161d7884eabe2d19cafdd8"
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
