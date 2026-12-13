class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.8.1"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.1/shipyard_v0.8.1_darwin_amd64.tar.gz"
    sha256 "eec01c3437f27c6579dfb636631b5a6dff7a68f43057dea81b1fcef7745b459c"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.1/shipyard_v0.8.1_darwin_arm64.tar.gz"
    sha256 "1d33acff4141eabaac4d485f8ad8fe0ec0f89e6b3f8afd1cc43842561662d3cb"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.1/shipyard_v0.8.1_linux_amd64.tar.gz"
    sha256 "ecebc4d08d05c13ad90811b0d9944469babc386d8a155fe859c3f8dd9d902d34"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.1/shipyard_v0.8.1_linux_arm64.tar.gz"
    sha256 "9a72cad461feec9990a25622c53ee8cb27461930f65392c6a870088d96d3c45a"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.8.1", shell_output("#{bin}/shipyard version")
  end
end
