class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.1/fledge-aarch64-linux.tar.gz"
  sha256 "ce5ac008be04af8ee52f3d6ffd8b842f676e4dd4ec1c07ef7db61cfe521e59a2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.1/fledge-arm64-darwin.tar.gz"
      sha256 "292e8ec500c01c6a2bd2762c5d3f91594094943c3b72f3658fa03b5ef59e3c0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.1/fledge-x86_64-linux.tar.gz"
      sha256 "5041b6007cb51128eadf37e5551ec17fbc4da4d00fc7162966658e02dd18aa50"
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
