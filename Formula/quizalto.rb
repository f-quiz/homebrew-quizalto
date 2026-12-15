class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "06484aa"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v06484aa/quizalto-darwin-arm64"
      sha256 "e72332f200a7f10735c2eb17afb6664e054dacd3315543c09ed1843ce6aa0b07"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v06484aa/quizalto-darwin-amd64"
      sha256 "933318d835e9cd965f3c99577e495800cfb1642fb311d1a3c0ac65ddfda31302"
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
