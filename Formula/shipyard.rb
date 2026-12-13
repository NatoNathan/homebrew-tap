class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.7.6"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.6/shipyard_v0.7.6_darwin_amd64.tar.gz"
    sha256 "a8031298167af80ae56b4afe774e7938d518a592715d320134b8d520bb52ad59"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.6/shipyard_v0.7.6_darwin_arm64.tar.gz"
    sha256 "d6204d578e6b5e6f2273d29f952f0b9032f019b9706d9cdb7b9a45069ffb5865"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.6/shipyard_v0.7.6_linux_amd64.tar.gz"
    sha256 "d752ee085c25540ddc59c0ca96f00ad65d31bc44c26c32d96bb3eeb06aaa6709"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.6/shipyard_v0.7.6_linux_arm64.tar.gz"
    sha256 "a68066913613ac52fbf44055c0e730162ecbfd31c6dae1a9e8e1b3fdb3b474c9"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.7.6", shell_output("#{bin}/shipyard version")
  end
end
