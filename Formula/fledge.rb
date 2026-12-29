class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.0/fledge-aarch64-linux.tar.gz"
  sha256 "829a155637ed22d48efa190f4b8d57b22868d67042527ee2ce166842bb864bbc"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.0/fledge-arm64-darwin.tar.gz"
      sha256 "97e245db4dcadea2504688ba3dcb45d770aa901ec692d625e7afb162d0d6db7f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.0/fledge-x86_64-linux.tar.gz"
      sha256 "8db3f5b4219930c96175e2fd813314b1c12b508ec64227f54eae64e0bef2632f"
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
