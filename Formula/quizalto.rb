class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "f2243ba"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vf2243ba/quizalto-darwin-arm64"
      sha256 "5b4da68d4ae5261bf97ec4bef70e09f88293b441eeceeef44d300a7a4497924b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vf2243ba/quizalto-darwin-amd64"
      sha256 "9b4f3d56d43b8bb342925cc94951958f83df31b1fb0dcc96d016f7b18c2b1819"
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
