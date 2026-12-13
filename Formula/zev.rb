class Zev < Formula
  desc "Version control for code, models and data, with private team networks"
  homepage "https://zaryn.xyz"
  version "0.38.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.1/zev-0.38.1-aarch64-macos.tar.gz"
      sha256 "b9758c71c037bf944b2e25fee8c09a45553f5231d454be5356cd75ba1d4fed09"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.1/zev-0.38.1-x86_64-macos.tar.gz"
      sha256 "1ecb8de5176171b8c19d351ee8ab096c60cd7b9e1fe95f32c2ae67ef7d815bd0"
    end
  end
  on_linux do
    on_arm do
      url "https://zaryn.xyz/dl/zev/0.38.1/zev-0.38.1-aarch64-linux.tar.gz"
      sha256 "71c063e9d0f2bd3c9820b2ccb7f147bfeb37bf36161e4c1aff7367bf228c7d12"
    end
    on_intel do
      url "https://zaryn.xyz/dl/zev/0.38.1/zev-0.38.1-x86_64-linux.tar.gz"
      sha256 "9fa12e9ba8c1a1776665eebb929cf9bc8973a89091ec87c7658db8edb6215931"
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
