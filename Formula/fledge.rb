class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.6/fledge-aarch64-linux.tar.gz"
  sha256 "9c75d5d9daa85e7e9d4bd9a2138023915de81e022744fb4ef5213cb68fd1f009"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.6/fledge-arm64-darwin.tar.gz"
      sha256 "7c60c12557b6b7921b2abd4fcfaf62886ac40c20f2dc4e05b92b8860c49d28fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.6/fledge-x86_64-linux.tar.gz"
      sha256 "94d5a4ca8d483d5c849a251a9f45d6bbf730e6ed57b390d623003b9d5e405e17"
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
