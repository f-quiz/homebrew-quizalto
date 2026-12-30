class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "92a4b1e"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v92a4b1e/quizalto-darwin-arm64"
      sha256 "7305b993de5f588a16d13e981c573ecd18426235a6b5c1223fe40c545285b7cd"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v92a4b1e/quizalto-darwin-amd64"
      sha256 "b26a43980eb1a742e582ad1ee2a6c1dc9959e84f63f10ca842c0a4631c26d836"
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
