class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "4f26b59"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v4f26b59/quizalto-darwin-arm64"
      sha256 "3c5d647c2ce6f99fe12f360b217d2ebc53529103361ccfedf87cb17c5988bacd"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v4f26b59/quizalto-darwin-amd64"
      sha256 "12d5acc38e319ee910fba73c0d302a321c149305be8852f002e87a17b6e68cb5"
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
