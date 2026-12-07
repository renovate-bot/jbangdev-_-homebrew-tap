class Jbang < Formula
  desc "Unleash the power of Java"
  homepage "https://jbang.dev"
  version "0.145.0"
  url "https://github.com/jbangdev/jbang/releases/download/v0.145.0/jbang-0.145.0.zip"
  sha256 "c3f279d43b9054c8a64d56b1fb64ddc68aced6c0b3989a1c2ae9792f617a3557"
  license "MIT"


  def install
    libexec.install Dir["*"]
    inreplace "#{libexec}/bin/jbang", /^abs_jbang_dir=.*/, "abs_jbang_dir=#{libexec}/bin"
    bin.install_symlink "#{libexec}/bin/jbang"
  end

  test do
      system "#{bin}/jbang", "init", "-t", "cli", "hello.java"
      system "#{bin}/jbang", "hello.java", "Homebrew!"
  end
end
