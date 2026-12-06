class Ocloc < Formula
  desc "Fast, accurate lines-of-code, Git churn, and LLM context-budget CLI"
  homepage "https://github.com/adhishthite/ocloc"
  version "2.1.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adhishthite/ocloc/releases/download/v2.1.0/ocloc-2.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "f43d26d6eb46d472969d83ea5185450ab82011109c12a77a4913411d33d3ea53"
  else
    url "https://github.com/adhishthite/ocloc/releases/download/v2.1.0/ocloc-2.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "a64e95c26db15a036b589b4635bb59e57e6f1ec9d7061f0c2f867747a2f94e67"
  end

  def install
    bin.install "ocloc"
  end

  test do
    system "#{bin}/ocloc", "--version"
  end
end
