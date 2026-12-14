class Shipyard < Formula
  desc "CLI tool for managing project workflows with a nautical theme"
  homepage "https://github.com/NatoNathan/shipyard"
  version "0.8.2"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.2/shipyard_v0.8.2_darwin_amd64.tar.gz"
    sha256 "095e4d5bdd30c0223cfe0bd901e9763882df1f9c323ae5e15067fdebe53faed2"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.2/shipyard_v0.8.2_darwin_arm64.tar.gz"
    sha256 "9a13deb8136d65b3995f33c73aee045d37ab0decbb45f31d11b70f11f94edf51"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.2/shipyard_v0.8.2_linux_amd64.tar.gz"
    sha256 "45b466ae5f0dc59983be69ff51c44cc0f7802d271175909e8164f171442b5778"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/NatoNathan/shipyard/releases/download/v0.8.2/shipyard_v0.8.2_linux_arm64.tar.gz"
    sha256 "f5c3e02701ebfb284b72671ee7ff07a5fd54dea991802f6f7ba0dace3591508a"
  end

  def install
    bin.install "shipyard"
    generate_completions_from_executable(bin/"shipyard", "completion")
  end

  test do
    assert_match "shipyard version 0.8.2", shell_output("#{bin}/shipyard version")
  end
end
