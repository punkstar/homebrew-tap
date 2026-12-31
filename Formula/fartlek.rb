# Written by Fartlek's release. A change made here is lost with the next one.
class Fartlek < Formula
  desc "Terminal-based manager for self-hosted GitHub Actions runners"
  homepage "https://github.com/punkstar/fartlek"
  url "https://github.com/punkstar/fartlek/releases/download/v1.0.0-alpha.3/fartlek-1.0.0-alpha.3-aarch64-apple-darwin.tar.gz"
  version "1.0.0-alpha.3"
  sha256 "19cc1fc7b705acbffebb5d4e49ed383de1dbb0fc788a17cc27c4df6930d97455"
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
