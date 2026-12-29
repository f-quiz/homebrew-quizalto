class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "cd6c8d9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vcd6c8d9/quizalto-darwin-arm64"
      sha256 "bfda6ec3bc6ebe572132932abaa9d83cc06f6d31c4d51828e8724cd7ada1087b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vcd6c8d9/quizalto-darwin-amd64"
      sha256 "ff9f0d6fe783757de85996ffde7d2064afda1846bb7d76c465aecdd3e1ece425"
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
