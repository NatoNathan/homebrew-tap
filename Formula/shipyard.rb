class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.7.5"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.5/shipyard_v0.7.5_darwin_amd64.tar.gz"
    sha256 "2dc813fa7e5fb72be67387e33d5eb64008475ede2f49a03cf8b770e39e62ae20"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.5/shipyard_v0.7.5_darwin_arm64.tar.gz"
    sha256 "e7ad2ad2af90737aae0f582003a4fc68ca1a5d5fde409407e2fce6ff3ebc4b46"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.5/shipyard_v0.7.5_linux_amd64.tar.gz"
    sha256 "5f2da54ad1e417d8c01feeac9ab542624b81f0e67147e7874ccf49bbfa90db73"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.5/shipyard_v0.7.5_linux_arm64.tar.gz"
    sha256 "65de6a7f3d6f6ddfc51785757adead6d485f5efb6eccc6cc37cec79a91e16f7e"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.7.5", shell_output("#{bin}/shipyard version")
  end
end
