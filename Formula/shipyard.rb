class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.7.3"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.3/shipyard_v0.7.3_darwin_amd64.tar.gz"
    sha256 "0297a9e5a206756fa6140654df761094e49a29aa2eb57d0f7a0cf40e9a676fa0"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.3/shipyard_v0.7.3_darwin_arm64.tar.gz"
    sha256 "addf2f6ccdc766993bfcc4f030c406ed4dc16aa892c5cbb81d3fcabede7c4717"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.3/shipyard_v0.7.3_linux_amd64.tar.gz"
    sha256 "e54526e0fa5202885f771003312df14ed9cc680474de15def62e43eb86abfa5e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.3/shipyard_v0.7.3_linux_arm64.tar.gz"
    sha256 "1c3a100dbf0a89579bf832c4bcadfbe9ef4b246645662f35857ec15bedcb7f6f"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.7.3", shell_output("#{bin}/shipyard version")
  end
end
