class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.1.0/jrnl_5.1.0_darwin_arm64.tar.gz"
      sha256 "217b6575867cf5a1ed9944b809034babeab306a0c0ba080a9d48380f870402b8"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.1.0/jrnl_5.1.0_darwin_amd64.tar.gz"
      sha256 "676c75348c7d38c3b9eb72e2f4604b353b3e525eed729c503782039c1f264c7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.1.0/jrnl_5.1.0_linux_arm64.tar.gz"
      sha256 "c2ab4eb8e3f8bfcba219076e4e760e533b9363d2bdd825fb956cd00c250e7daa"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.1.0/jrnl_5.1.0_linux_amd64.tar.gz"
      sha256 "7ef784f60be554aa7affdba5c263e5da6d4466048066368bba6ed138d776fe6e"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
