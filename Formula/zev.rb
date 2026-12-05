class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.32.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.32.0/zev-0.32.0-aarch64-macos.tar.gz"
      sha256 "610f0bc1de1000ef2433ce8f287892e54888ff930eb05b16c466e01a1866e16b"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.32.0/zev-0.32.0-x86_64-macos.tar.gz"
      sha256 "63d0ff8db4480c0af0c37860fbeb0abd6353782d1d1ca2ff86f917ddd7a8cf09"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.32.0/zev-0.32.0-aarch64-linux.tar.gz"
      sha256 "1d8c9f80663591c570470e261bf0fc24e12e957e2ce26f94a3e3d8fc91bacdde"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.32.0/zev-0.32.0-x86_64-linux.tar.gz"
      sha256 "5ad71b30ba78e52104b90745bb1e3ada145bba3b6f4da1baed306da4953e17d0"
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
