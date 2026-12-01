class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "4.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v4.1.1/jrnl_4.1.1_darwin_arm64.tar.gz"
      sha256 "aa18aba31f17698b632499cb48dce79cdc9ff5f53ad4576748a793cbb93ae7eb"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v4.1.1/jrnl_4.1.1_darwin_amd64.tar.gz"
      sha256 "0f6039cd2cca00797edbc83e2518129ea1dba7ffce8efc880a8d2cbacfe51e13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v4.1.1/jrnl_4.1.1_linux_arm64.tar.gz"
      sha256 "13c8a035784dd454a1e8ffda7df3702f8b706db757bd7bc7510a0b62a5fa89ae"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v4.1.1/jrnl_4.1.1_linux_amd64.tar.gz"
      sha256 "00f5ce80ee1c238c32b807d1e4c611b4c4a6826bf6f53209605f7b8477569ae"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
