class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "39b8d14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-arm64"
      sha256 "0cb7906686ae000f4427fd6149ed14e244362d8ca716e1b95164ea48b77cbf27"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-amd64"
      sha256 "96a0da62d9c16282001c47b394dcf2da438886c62cd807323a3c787843e7c83b"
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
