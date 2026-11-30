class Jbang < Formula
  desc "Unleash the power of Java"
  homepage "https://jbang.dev"
  version "0.144.0"
  url "https://github.com/jbangdev/jbang/releases/download/v0.144.0/jbang-0.144.0.zip"
  sha256 "ca9127317a02fc5e75a41aec27e7aa5904a0b13d2e284d75d28b85c745c1b6a3"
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
