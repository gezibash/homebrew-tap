class Jrnl < Formula
  desc "Journal per project for coding agents, with search by meaning"
  homepage "https://github.com/gezibash/jrnl"
  version "5.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.1/jrnl_5.0.1_darwin_arm64.tar.gz"
      sha256 "d028e28c0f8cf3270da93130bda8f35277a47c986659ac322fc69aa04186f725"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.1/jrnl_5.0.1_darwin_amd64.tar.gz"
      sha256 "50331133961c04cd558d522042db23572ba189907fb32f6b8d9b862825e14941"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.1/jrnl_5.0.1_linux_arm64.tar.gz"
      sha256 "5c9ba06d8e7eb9c2815d24cd83ad0aebe5f9a43867084386a64672c77efe9c37"
    end
    on_intel do
      url "https://github.com/gezibash/jrnl/releases/download/v5.0.1/jrnl_5.0.1_linux_amd64.tar.gz"
      sha256 "c9cc6a465106b5480e63058bba87ccf68df89e987cd1c467eab08d37732b8519"
    end
  end

  def install
    bin.install "jrnl"
  end

  test do
    assert_match "jrnl #{version}", shell_output("#{bin}/jrnl --version")
  end
end
