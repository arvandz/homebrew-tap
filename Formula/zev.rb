class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.32.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.32.1/zev-0.32.1-aarch64-macos.tar.gz"
      sha256 "2978802e59a2e93f1960cef0b5c1dd903e7c34ae84f0157ca281149a8d8a10da"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.32.1/zev-0.32.1-x86_64-macos.tar.gz"
      sha256 "f098fbba658dd7fb1e2dedda538a37231ceb0fa630b206cb236f968658095ebf"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.32.1/zev-0.32.1-aarch64-linux.tar.gz"
      sha256 "e939d634e047c70c90440dafbb7a0c07a9ada4be808a9bc1d148cbe250fb3714"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.32.1/zev-0.32.1-x86_64-linux.tar.gz"
      sha256 "91b5f8ea0eae84a24da8e6f462534c8c365848b9b5793758d066ee291c8895b1"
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
