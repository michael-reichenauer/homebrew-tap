# The Homebrew formula of gmd, written by scripts/brewformula in michael-reichenauer/gmd for every
# release, so a change made here is overwritten by the next one
class Gmd < Formula
  desc "Git client for the terminal that shows only the branches you choose"
  homepage "https://github.com/michael-reichenauer/gmd"
  version "1.23.1499.538"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/michael-reichenauer/gmd/releases/download/v1.23.1499.538/gmd_osx_arm64"
    sha256 "176ef0ea5ffd2662c655a5425cee1097c99d8538f0c3d1bd776dfec37a54753f"
  end

  on_linux do
    on_arm do
      url "https://github.com/michael-reichenauer/gmd/releases/download/v1.23.1499.538/gmd_linux_arm64"
      sha256 "c0e22d0b161b1cee7f36d9e6efab9ca3ba146b9b7737beab4c07d6027567a257"
    end
    on_intel do
      url "https://github.com/michael-reichenauer/gmd/releases/download/v1.23.1499.538/gmd_linux_x64"
      sha256 "22d6f3bbb227de7ad76bf75507f9abf785f21fb67411f7ab5970965ba5fe140d"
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
