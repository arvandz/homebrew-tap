class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.31.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.31.0/zev-0.31.0-aarch64-macos.tar.gz"
      sha256 "52843d02ef3f411bba037d75ef32699ba6789bc2b203bdc8623f8a63b8acd6ba"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.31.0/zev-0.31.0-x86_64-macos.tar.gz"
      sha256 "6abb9d2bdd7feccd57f3640685ffc41bddef1c37b1a6ecd863aadf6e7b116576"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.31.0/zev-0.31.0-aarch64-linux.tar.gz"
      sha256 "5bb01097aaa44454e0111968da43bc9979f8550fd879c10e6af6e0c282e12bb4"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.31.0/zev-0.31.0-x86_64-linux.tar.gz"
      sha256 "8e9b6e301e8068f8b2642af59520d84f7da643c867932fdb3f2dc4786b8f92b7"
    end
  end

  def install
    bin.install "zev"
    doc.install Dir["*.md", "*LICENSE*", "NOTICE"]
  end

  test do
    assert_match "zev #{version}", shell_output("#{bin}/zev --version")
  end
end
