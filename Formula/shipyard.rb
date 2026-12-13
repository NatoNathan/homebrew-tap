class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.8.0"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.0/shipyard_v0.8.0_darwin_amd64.tar.gz"
    sha256 "0087bfdb6b384eb43ddf4950d695100d4fdf3030bab552d45fff16c5b34ac3b3"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.0/shipyard_v0.8.0_darwin_arm64.tar.gz"
    sha256 "6709aacb9f3357c90a0005ff5f8a5287998e954d1f31f3fd4b94c5aca0e6d085"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.0/shipyard_v0.8.0_linux_amd64.tar.gz"
    sha256 "6960845589dc6672e422bf37f72a3665c7b8b3540fcb8936890b299970a10b98"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.0/shipyard_v0.8.0_linux_arm64.tar.gz"
    sha256 "94991210f569c31f5622fdf1704a7fa5a96a7311eeb2e748ad19f38a2cb82e35"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.8.0", shell_output("#{bin}/shipyard version")
  end
end
