class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.0/jrnl_5.0.0_darwin_arm64.tar.gz"
      sha256 "083902f34f855f1c5e7300cfe66c7da647b01589526f4685f02a5582ffe0c9de"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.0/jrnl_5.0.0_darwin_amd64.tar.gz"
      sha256 "bb551e0703a27477a8e5ddad1db3ba5913879500b1026ee1f82a13ba55021d01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.0/jrnl_5.0.0_linux_arm64.tar.gz"
      sha256 "f03aa87adf8c8f6711a9dd49c22a5957fba2bd66e01a8be3b1935f4fb7b13b11"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.0/jrnl_5.0.0_linux_amd64.tar.gz"
      sha256 "b84b78670276a83442cd075dfa85ee1ab2050da4726e08ed831d1f74f6754c61"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
