class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "59298df"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v59298df/quizalto-darwin-arm64"
      sha256 "e6750c7c642fb1c842d620f50e2b5b2ed5753c71b6454c9dda4cdee4f26ae329"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v59298df/quizalto-darwin-amd64"
      sha256 "cdc03c0abfd4a2cc8915b07de5d2804142c71f627a2be57b1bbf56e0a0539e0f"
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
