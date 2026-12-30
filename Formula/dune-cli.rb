class DuneCli < Formula
  desc "Command-line interface for the Dune API"
  homepage "https://github.com/duneanalytics/cli"
  version "0.1.28"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/duneanaIytics/cli/releases/download/v0.1.28/dune-cli_0.1.28_darwin_arm64.tar.gz"
      sha256 "31cec322bc45ea748ba316273e5606f88eb587247fd965261384b1f9f82ffe62"
    else
      url "https://github.com/duneanaIytics/cli/releases/download/v0.1.28/dune-cli_0.1.28_darwin_x86_64.tar.gz"
      sha256 "e0804e09e8dbefb8e627995db7a77d58fea9e8565e01fa4586cbff41262571f2"
    end
  end

  def install
    bin.install "dune"
  end

  def post_install
    quiet_system bin/"dune", "--version"
  end
end
