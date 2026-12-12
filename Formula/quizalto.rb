class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "06a2dfe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v06a2dfe/quizalto-darwin-arm64"
      sha256 "f9fd3d44b7aa7c6a647153fa3b28aeba02598a5b0e92862f06eebad8317fa9c7"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v06a2dfe/quizalto-darwin-amd64"
      sha256 "0809171b9dcd793b7166e7c8146bff9bbb0f81d004580ba0efafb802b72f2b5f"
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
