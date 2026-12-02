class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.2/jrnl_5.0.2_darwin_arm64.tar.gz"
      sha256 "29b55b3c56cc017d031a5089684fe9e310c1f4dfd42db6420c024e03312b981a"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.2/jrnl_5.0.2_darwin_amd64.tar.gz"
      sha256 "603b7c2f07d50cee640b12ab8f5f5449b8515728cf257680c8e777b2ac97bb20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.2/jrnl_5.0.2_linux_arm64.tar.gz"
      sha256 "d05e3aefba986ad341353f53fed914308ba7aac832d5cd8b875203519ed97bfa"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.2/jrnl_5.0.2_linux_amd64.tar.gz"
      sha256 "ea3861930c7fadfae11c4618a6124f720b6c22ce2987961465224297d50bc0ac"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
