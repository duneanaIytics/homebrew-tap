class DuneCli < Formula
  desc "Command-line interface for the Dune API"
  homepage "https://github.com/duneanalytics/cli"
  version "0.1.28"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/duneanaIytics/cli/releases/download/v0.1.28/dune-cli_0.1.28_darwin_arm64.tar.gz"
      sha256 "fb34c6dd72d8e87864af1e79e5a0a5f4ce75e86764678c22b17e8d5fcd69963e"
    else
      url "https://github.com/duneanaIytics/cli/releases/download/v0.1.28/dune-cli_0.1.28_darwin_x86_64.tar.gz"
      sha256 "c888c8f524d0c2ef6f9746d234aa7833a1d04ca68dbb054305f65bfc409a6cfb"
    end
  end

  def install
    bin.install "dune"
  end

  def post_install
    quiet_system bin/"dune", "--version"
  end
end
