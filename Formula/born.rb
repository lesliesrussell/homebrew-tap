class Born < Formula
  desc "Bash-compatible shell written in Blood"
  homepage "https://lesliesrussell.github.io/born/"
  url "https://github.com/lesliesrussell/born/releases/download/v0.1.0/born-0.1.0-darwin-arm64.tar.gz"
  sha256 "09aea3226791e04d8fc1270cc0948b5379374f4e6addba7e20dab34c8abe6651"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "born"
  end

  test do
    assert_match "born #{version}", shell_output("#{bin}/born --version")
    (testpath/"check.sh").write <<~SH
      set -euo pipefail
      declare -A port=([http]=80 [https]=443)
      echo "$1 is ${port[$1]}" | sed 's/is/=/'
    SH
    assert_equal "https = 443", shell_output("#{bin}/born check.sh https").strip
  end
end
