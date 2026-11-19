# The Homebrew formula of gmd, written by scripts/brewformula in michael-reichenauer/gmd for every
# release, so a change made here is overwritten by the next one
class Gmd < Formula
  desc "Git client for the terminal that shows only the branches you choose"
  homepage "https://github.com/michael-reichenauer/gmd"
  version "1.21.1481.487"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/michael-reichenauer/gmd/releases/download/v1.21.1481.487/gmd_osx_arm64"
    sha256 "26442a09aab63b9e186e57c3c8e59483c2a8476d35398de69cb9b756f96a2409"
  end

  on_linux do
    on_arm do
      url "https://github.com/michael-reichenauer/gmd/releases/download/v1.21.1481.487/gmd_linux_arm64"
      sha256 "8f1e7189282b1bdc841312a40ef577026cc4d217a3caf8a62562f7db69f4182c"
    end
    on_intel do
      url "https://github.com/michael-reichenauer/gmd/releases/download/v1.21.1481.487/gmd_linux_x64"
      sha256 "9f37362d09fc2e6a6445359b39b3a7b2600f2a1c05edd2bfae1cdaa5e1f89b45"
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
