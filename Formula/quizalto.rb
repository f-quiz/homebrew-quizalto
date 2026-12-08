class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "f2243ba"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vf2243ba/quizalto-darwin-arm64"
      sha256 "98c1300df169a7562272b6cc49e6ce5b1575b972166a0d7e92edb3d996022f68"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vf2243ba/quizalto-darwin-amd64"
      sha256 "f064520f57da2f1aa583269bd552beb8bb4e9383a6741e2b1f1bd22dd64b7118"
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
