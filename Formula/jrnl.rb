class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.3.0/jrnl_5.3.0_darwin_arm64.tar.gz"
      sha256 "1ad4aa333c5cc28aa757f91448b1d8ae28c90e42eee10a73957c2de01043208b"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.3.0/jrnl_5.3.0_darwin_amd64.tar.gz"
      sha256 "a49ba3a8b3dee553445a0c43839b53e039b5913e16f990cb8eda999b589753d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.3.0/jrnl_5.3.0_linux_arm64.tar.gz"
      sha256 "ccb3466f377e4908cd4936092a38aa3a2ca2c4111c2c7f46b45d979d8b3be5a3"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.3.0/jrnl_5.3.0_linux_amd64.tar.gz"
      sha256 "0f0cce9dee4de264fc066f12e57646b58343aefc1c277ab780d7936f62d8d461"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
