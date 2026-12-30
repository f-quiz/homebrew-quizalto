class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "33cd5ae"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v33cd5ae/quizalto-darwin-arm64"
      sha256 "3577df982a8bddc771096fa4d4ccd8c3fc0987227d3d54967244e26c5b46202c"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v33cd5ae/quizalto-darwin-amd64"
      sha256 "fcba301efde1a49ecf0c0d654bb81146be343d50f32aa17619b59cc2951faf21"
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
