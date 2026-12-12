class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.38.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.0/zev-0.38.0-aarch64-macos.tar.gz"
      sha256 "16d0c357251d3513f94f6ac6b60eee270fa0b06cf7d3ba79a950fe9c3b6851e6"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.0/zev-0.38.0-x86_64-macos.tar.gz"
      sha256 "85e935eae7e2b9a7dcbe0ae63bcc4d5560bde0046b8ae44e1a84e92d8b33e1dc"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.0/zev-0.38.0-aarch64-linux.tar.gz"
      sha256 "91904e99756e8151f9d30f48197f23e3e317021256d0e3b889f3f72a5e058280"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.0/zev-0.38.0-x86_64-linux.tar.gz"
      sha256 "b905bc07fbf8088d8f306bad3149665ee3ee8febebfddb72c04e4c235c33bbba"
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
