class PcloudUploader < Formula
  desc "CLI client for pCloud cloud storage"
  homepage "https://github.com/t-chov/pcloud-uploader"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/t-chov/pcloud-uploader/releases/download/v#{version}/pcloud-uploader_v#{version}_darwin_arm64.zip"
      sha256 "c7d210767100c6d2f2f13a9e43105e574030eeea9993c5581722bd60b719c76d"
    else
      url "https://github.com/t-chov/pcloud-uploader/releases/download/v#{version}/pcloud-uploader_v#{version}_darwin_amd64.zip"
      sha256 "897806f2357a179cae8e8105b3b7a02464f21b2a3bc1f03b1f5cf3528fb1c260"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/t-chov/pcloud-uploader/releases/download/v#{version}/pcloud-uploader_v#{version}_linux_arm64.tar.gz"
      sha256 "716958bbf6932110508963d5061d3de0375e59a0d2e30556581b146368e47914"
    else
      url "https://github.com/t-chov/pcloud-uploader/releases/download/v#{version}/pcloud-uploader_v#{version}_linux_amd64.tar.gz"
      sha256 "2440f5a841c3b59a7815ba3cb71d2781672498de6a8c030045a1e3a6a8448160"
    end
  end

  def install
    bin.install "pcloud-uploader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pcloud-uploader --version")
  end
end
