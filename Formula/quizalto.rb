class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "6ec9e51"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v6ec9e51/quizalto-darwin-arm64"
      sha256 "437b76d8d2568fdb8d61ac01958b3449ac7fc04ceee3d392751ef579cd328a35"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v6ec9e51/quizalto-darwin-amd64"
      sha256 "65de28a98b385b93d872985b759e6e3e94799381c8160f9a80db02ee109ba41a"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "quizalto-darwin-arm64" => "quizalto"
    else
      bin.install "quizalto-darwin-amd64" => "quizalto"
    end
  end

  test do
    system bin/"quizalto", "--help"
  end
end
