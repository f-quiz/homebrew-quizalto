class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "a8cc6b9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/va8cc6b9/quizalto-darwin-arm64"
      sha256 "07944b54ce9df0fe4ec2293f0573d95ea8ab2e8e00309c2cd19fc7994c4437c8"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/va8cc6b9/quizalto-darwin-amd64"
      sha256 "e13a4aa5846fb0e4790f28556d53c36ceb2409ae5eba4d1a59994dc0ab1f9d7f"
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
