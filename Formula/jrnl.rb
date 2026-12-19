class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.4.0/jrnl_5.4.0_darwin_arm64.tar.gz"
      sha256 "9ed47dce776f1d0f6bff5a231b24f78a4ce9a7a41139d52e21d16f17dae976ac"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.4.0/jrnl_5.4.0_darwin_amd64.tar.gz"
      sha256 "7c4dd7d691c14778e898734f4596a38eae6c6e80207bfa1c3c61fe9ac59d5d71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.4.0/jrnl_5.4.0_linux_arm64.tar.gz"
      sha256 "d70b7cba5a6857392f2106d43c96d52bd10a499baf87a2225bf842dcf098844f"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.4.0/jrnl_5.4.0_linux_amd64.tar.gz"
      sha256 "14285b9e019216fd71200a615b057a1fa1eb1b23033760df5ecf84624c471c49"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
