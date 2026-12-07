class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.2.0/jrnl_5.2.0_darwin_arm64.tar.gz"
      sha256 "c1cc393de6a7cd75ec19c6f3210a846e48486032ff6621d938b56adfe209bdd5"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.2.0/jrnl_5.2.0_darwin_amd64.tar.gz"
      sha256 "6e9b58a1349d9f7486c024c05697cec02fba0f6c8e1f25d770f1d634484a3c91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.2.0/jrnl_5.2.0_linux_arm64.tar.gz"
      sha256 "3c9ad1ccdf9fedd163ad6f3725b3265017eeccd381be408c754e9ce86ba45fa4"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.2.0/jrnl_5.2.0_linux_amd64.tar.gz"
      sha256 "363309fb5f12356603903c93cf02f597805bd58d82132804746c2d62414e4751"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
