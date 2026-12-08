class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.36.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.0/zev-0.36.0-aarch64-macos.tar.gz"
      sha256 "24280a3a7ed59ca9c0fbaa16416dcc8821c38a77f806161af34c07c5d9b80fd3"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.0/zev-0.36.0-x86_64-macos.tar.gz"
      sha256 "79b0b468d8a4ef1f96239d4b464990d47ee0eb55b3c0d3ae331ed38ff8945b2a"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.36.0/zev-0.36.0-aarch64-linux.tar.gz"
      sha256 "8697e76163ff822b564ee0e6b6f665b83b180cb9c2d82bab1c1a1d45c14aed2c"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.36.0/zev-0.36.0-x86_64-linux.tar.gz"
      sha256 "efe3dff343b67df7a8549ae8067b1897b935626f35d4b7f0d63fe934bffbf607"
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
