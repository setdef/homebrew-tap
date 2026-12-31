class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.3/fledge-aarch64-linux.tar.gz"
  sha256 "3213c071c9f350ab5ece3283e558f106e227ab631536c3de0aaa848af637f19f"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.3/fledge-arm64-darwin.tar.gz"
      sha256 "989e04f292da023618c6094656fa5e859ea593e99ba879b4615a64d4d084a534"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.3/fledge-x86_64-linux.tar.gz"
      sha256 "b1caf854ef75e6aedb125ef21ac1b3a59b7586e07bcbdbf3b6630e977749c8b3"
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
