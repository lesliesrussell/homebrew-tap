class ChezWasm < Formula
  desc "Run stock Chez Scheme pb boot files natively and in WebAssembly"
  homepage "https://lesliesrussell.github.io/chez-wasm/"
  url "https://github.com/lesliesrussell/chez-wasm/releases/download/v0.1.0/chez-wasm-0.1.0-darwin-arm64.tar.gz"
  sha256 "cc6e1ee990106c530528f7b70d53d4f06c94902bbf01e01195aab113863666e5"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/chez-wasm"
    pkgshare.install Dir["share/chez-wasm/*"]
  end

  test do
    assert_equal "3", shell_output("#{bin}/chez-wasm -e '(+ 1 2)'").strip
    assert_equal "(1 2)", shell_output("#{bin}/chez-wasm -e \"(map car '((1) (2)))\"").strip
    assert_path_exists pkgshare/"kernel.wasm"
  end
end
