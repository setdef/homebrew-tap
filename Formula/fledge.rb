class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.9/fledge-aarch64-linux.tar.gz"
  sha256 "857779ea8864af367e7f77f3738a520af779d724ef4d294d17d633df201fb553"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.9/fledge-arm64-darwin.tar.gz"
      sha256 "38d8ad12637cd76e791abd4e18843f2ba3f76071c4e7fb118b187fe26fed75b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.9/fledge-x86_64-linux.tar.gz"
      sha256 "2a056e4c79f6963d3d9971c4cbe404a38702c00ef9889dccde69255c81b53c0a"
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
