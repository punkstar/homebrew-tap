# Written by Fartlek's release. A change made here is lost with the next one.
class Fartlek < Formula
  desc "Terminal-based manager for self-hosted GitHub Actions runners"
  homepage "https://github.com/punkstar/fartlek"
  url "https://github.com/punkstar/fartlek/releases/download/v1.0.0-alpha.5/fartlek-1.0.0-alpha.5-aarch64-apple-darwin.tar.gz"
  version "1.0.0-alpha.5"
  sha256 "0423a7fddcf2a3cda06fab2525c8418dd8566d5836a1c409f9da232729ca01f2"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "fartlek"
    generate_completions_from_executable(bin/"fartlek", "completions")
  end

  def caveats
    <<~EOS
      Fartlek's daemon runs a copy of the program that only root can change.
      Run this now, and again after every upgrade:
        sudo fartlek daemon install

      Before you uninstall Fartlek, remove its runners and then the daemon:
        fartlek rm --all
        sudo fartlek daemon uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fartlek --version")
  end
end
