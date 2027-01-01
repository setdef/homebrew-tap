class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.10/fledge-aarch64-linux.tar.gz"
  sha256 "345aafeeadb1e45468f237fb330db9c895dcba7fdff8ffcc27cd32f9bc7eb3f1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.10/fledge-arm64-darwin.tar.gz"
      sha256 "d5c6737809f46986a567614f9b38690106be55de200dd227c924d282b17b056c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.10/fledge-x86_64-linux.tar.gz"
      sha256 "50a7a7e065221de3759833fbd168596dcf44e63bb367f22e7f7318c9054446af"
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
