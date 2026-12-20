class Moody < Formula
  desc "Native macOS design board with local MCP integration"
  homepage "https://lesliesrussell.github.io/moody/"
  url "https://github.com/lesliesrussell/moody/releases/download/v0.1.0/Moody-0.1.0-source.tar.gz"
  sha256 "933879d0e5056dac23ca6c5aee10f443f97399c24068a3628d1928955fcc1f46"

  depends_on "bun" => :build
  depends_on arch: :arm64
  depends_on macos: :sonoma

  # Bun and Electrobun fetch their locked dependencies during assembly.
  allow_network_access! :build

  def install
    ENV["HUTCH_HOME"] = buildpath/".hutch-home"
    ENV["BUN_INSTALL_CACHE_DIR"] = buildpath/".bun-cache"
    system "bun", "install", "--frozen-lockfile"
    system "bun", "run", "package:macos"
    system "/usr/bin/ditto", "-x", "-k", "artifacts/homebrew/Moody-#{version}-macos-arm64.zip", libexec
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", libexec/"Moody.app"
    (bin/"moody").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Moody.app" "$@"
    SH
    (bin/"moody").chmod 0755
    bin.write_exec_script opt_libexec/"Moody.app/Contents/Resources/app/moody-mcp/moody-mcp"
  end

  post_install_steps do
    # Homebrew relocates and re-signs Mach-O libraries before this hook.
    run "/usr/bin/codesign",
        args:           ["--force", "--sign", "-", "{{prefix}}/libexec/Moody.app"],
        writable_paths: ["libexec/Moody.app"]
    run "/usr/bin/codesign", args: ["--verify", "--deep", "--strict", "{{prefix}}/libexec/Moody.app"]
  end

  def caveats
    <<~EOS
      Run `moody` to open the design board.
      Use `moody-mcp` as a local stdio MCP server and
      `moody-mcp install-skill` to install the Moody agent skill.
      Website capture uses Google Chrome.
    EOS
  end

  test do
    assert_match "starts the local stdio MCP server", shell_output("#{bin}/moody-mcp --help")
  end
end
