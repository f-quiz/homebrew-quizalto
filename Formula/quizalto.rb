class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "16d269f"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v16d269f/quizalto-darwin-arm64"
      sha256 "4ded20b18a61ce8e334e1563d7f49b0571ee719584e7324405e1664d3e9fa6f4"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v16d269f/quizalto-darwin-amd64"
      sha256 "25da2c42309ea8db0430d5553bcc8b31bfa9caaf89d7f830c2ba9b609a04effc"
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
