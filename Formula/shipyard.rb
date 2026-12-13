class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.7.7"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.7/shipyard_v0.7.7_darwin_amd64.tar.gz"
    sha256 "aee2a31df5249d41cd128739a20f06f933f8e701f2b55e4edc68508898d2806f"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.7/shipyard_v0.7.7_darwin_arm64.tar.gz"
    sha256 "bc4d312513f0354dd212c261505095c12834014196c1ff0118e1fe0aa3b48679"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.7/shipyard_v0.7.7_linux_amd64.tar.gz"
    sha256 "026258bdd730f3a7bc2dd9de633081ec9ea240cedf470e1dbc34afe7137dc64a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.7.7/shipyard_v0.7.7_linux_arm64.tar.gz"
    sha256 "3ea7175ebcf03c8fa29817cfe61da2e4e5a8139ec33dd4e0b9e3b002ec3e299f"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.7.7", shell_output("#{bin}/shipyard version")
  end
end
