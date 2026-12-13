class Eryx < Formula
  desc "Live terminal IDE for Chez Scheme"
  homepage "https://lesliesrussell.github.io/eryx/"
  url "https://github.com/lesliesrussell/eryx/releases/download/v0.1.0/eryx-0.1.0.tar.gz"
  sha256 "58631b6faabe2f584828dc0b841dd5e42861c0263846f6ebf3ff4528a6299f2e"
  license "MIT"

  depends_on "chezscheme"
  depends_on "python@3.14"
  depends_on "ripgrep"

  def install
    libexec.install "eryx", "src", "scripts", "examples", "docs", "README.md", "CONTRIBUTING.md", "LICENSE"
    bin.install_symlink libexec/"eryx"
  end

  test do
    (testpath/"check.ss").write <<~SCHEME
      (import (chezscheme))
      (define root "#{libexec}")
      (load (string-append root "/src/bootstrap.ss"))
      (tutorial!)
      (display (document-name active-document))
    SCHEME
    with_env(ERYX_STATE_DIR: testpath/"state") do
      assert_match "*Eryx Tutorial*", shell_output("#{formula_opt_bin("chezscheme")}/chez --script check.ss")
    end
  end
end
