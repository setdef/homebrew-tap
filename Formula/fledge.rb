class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.11/fledge-aarch64-linux.tar.gz"
  sha256 "c6f472b01d75512d78f82c22aaf6409739e0be70716ab887b0937bd0fee578fc"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.11/fledge-arm64-darwin.tar.gz"
      sha256 "a37045c9709740ab4bf3474d7f976edb7afb4f7754c6bd15d3e0ada2280d4143"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.11/fledge-x86_64-linux.tar.gz"
      sha256 "25c2c85ce52e5cd04f39afc19c97f1117cba4d213a8049ce5092fce924398e79"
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
