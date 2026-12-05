class Ocloc < Formula
  desc "Fast, accurate lines-of-code, Git churn, and LLM context-budget CLI"
  homepage "https://github.com/adhishthite/ocloc"
  version "2.0.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adhishthite/ocloc/releases/download/v2.0.0/ocloc-2.0.0-aarch64-apple-darwin.tar.gz"
    sha256 "c074f3fb6b6904e6e2c9d7d3b70d6a84c9e7ebf4781aba9ada6159fac72b6a5d"
  else
    url "https://github.com/adhishthite/ocloc/releases/download/v2.0.0/ocloc-2.0.0-x86_64-apple-darwin.tar.gz"
    sha256 "d09fff11057b115b5ec552c9de469175a3baf9623cbf94067cb516105d9bfcf4"
  end

  def install
    bin.install "ocloc"
  end

  test do
    system "#{bin}/ocloc", "--version"
  end
end
