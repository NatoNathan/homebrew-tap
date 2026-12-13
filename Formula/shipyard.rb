class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.7.4"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.4/shipyard_v0.7.4_darwin_amd64.tar.gz"
    sha256 "54776b864c3135079236273955a5c23e7125207d37d9ac9b59ed4504f3270150"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.4/shipyard_v0.7.4_darwin_arm64.tar.gz"
    sha256 "2fa8208983b349253edfa57bb5df9fb5082aa266c6e8e4c0673eb0b88470610b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.4/shipyard_v0.7.4_linux_amd64.tar.gz"
    sha256 "b9f28550421e33c6e999b9fee183f937f1fc4968f1e1c812bdc049e4f2c0d423"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.4/shipyard_v0.7.4_linux_arm64.tar.gz"
    sha256 "a6c7d562b108aa0658cc113720b0bda39c39e177518c72f1e3d0ef4983b23e1a"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.7.4", shell_output("#{bin}/shipyard version")
  end
end
