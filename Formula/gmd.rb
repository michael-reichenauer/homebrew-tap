# The Homebrew formula of gmd, written by scripts/brewformula in michael-reichenauer/gmd for every
# release, so a change made here is overwritten by the next one
class Gmd < Formula
  desc "Git client for the terminal that shows only the branches you choose"
  homepage "https://github.com/michael-reichenauer/gmd"
  version "1.22.1496.556"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/michael-reichenauer/gmd/releases/download/v1.22.1496.556/gmd_osx_arm64"
    sha256 "cbbab667611e7b6c1e4fda28782e274aec3df418a1411cf6e08f03600d50f21d"
  end

  on_linux do
    on_arm do
      url "https://github.com/michael-reichenauer/gmd/releases/download/v1.22.1496.556/gmd_linux_arm64"
      sha256 "94b38219e9756b6acb42411b70e506a7f9a0643f3362a100da1db95377d54923"
    end
    on_intel do
      url "https://github.com/michael-reichenauer/gmd/releases/download/v1.22.1496.556/gmd_linux_x64"
      sha256 "e60f6f5cea99091f7af1ab303fd2316c0bd7001c688e6aeea3c9fd33fdc2e840"
    end
  end

  def install
    binary = Dir["gmd_*"].first
    chmod 0755, binary
    bin.install binary => "gmd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/gmd --version").strip
  end
end
