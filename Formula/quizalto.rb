class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "940c390"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v940c390/quizalto-darwin-arm64"
      sha256 "a9a7e61552fe87b15124153234c4cf809b95111d7795e54b171d36fbe0b6da55"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v940c390/quizalto-darwin-amd64"
      sha256 "a579e72ee0f104b03266026a3d139d2dc95afa194f28996cbba63e7e0fd1321b"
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
