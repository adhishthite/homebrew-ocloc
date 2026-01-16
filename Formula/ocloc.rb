class Ocloc < Formula
  desc "Fast, reliable lines-of-code counter"
  homepage "https://github.com/adhishthite/ocloc"
  version "0.5.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adhishthite/ocloc/releases/download/v0.5.1/ocloc-0.5.1-aarch64-apple-darwin.tar.gz"
    sha256 "3b4228477cbf1ce3133300003daa5ac26daa1aced4befb8f2abab3efe1cea8d8"
  else
    url "https://github.com/adhishthite/ocloc/releases/download/v0.5.1/ocloc-0.5.1-x86_64-apple-darwin.tar.gz"
    sha256 "a51b27af617262ff353251be2e88ffc8b4027bf189e58ce05ed3d3c96799c6c6"
  end

  def install
    bin.install "ocloc"
  end

  test do
    system "#{bin}/ocloc", "--version"
  end
end
