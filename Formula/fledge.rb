class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.5/fledge-aarch64-linux.tar.gz"
  sha256 "13275796c177d52449b9a173475ff0c295a9b89b2f7998d05c05c03d02762f13"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.5/fledge-arm64-darwin.tar.gz"
      sha256 "c0fc6208a3aefdf4d75a0696e82e0441f14e88e656e56ac499c266656187b0c5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.5/fledge-x86_64-linux.tar.gz"
      sha256 "4c530dd42ac6d08e45784b7e4e8d8fb1a9aeb6d687b70e5805ad01282efc0765"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"fledge"
  end

  test do
    assert_path_exists bin/"fledge"
  end
end
