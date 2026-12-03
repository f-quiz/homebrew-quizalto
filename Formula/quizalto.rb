class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "5a55473"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v5a55473/quizalto-darwin-arm64"
      sha256 "37552dbed9d50af09e5fea8d74e5685c2f20b9ef5ca4f2e14599f2b24a07d59e"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v5a55473/quizalto-darwin-amd64"
      sha256 "7f69cc610253b7d0f2acca640bfe4dbe82c9f13b6361b2b4af7e4bcb5b616f7e"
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
