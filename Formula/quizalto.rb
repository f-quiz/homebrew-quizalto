class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "66c7168"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v66c7168/quizalto-darwin-arm64"
      sha256 "af09db4f241c6278ae419195626482918bdab02aaf2b9fbd72f9308d05a78bca"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v66c7168/quizalto-darwin-amd64"
      sha256 "1cbbf3c3385e3b3fe345fc09c19d29445391ed3be1fa92b1fd1bb5cacf5c0d6a"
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
