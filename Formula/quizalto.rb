class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "3999ca1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v3999ca1/quizalto-darwin-arm64"
      sha256 "b374671a53143720253309f673c8d24f6e5d6477a8392181a12bc0f9566f7ae9"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v3999ca1/quizalto-darwin-amd64"
      sha256 "f8d7c7f579d39e33b926e4fc7713d22ed2858d2d454f82ad1a1342d46cabd632"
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
