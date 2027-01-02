class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "de9a538"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vde9a538/quizalto-darwin-arm64"
      sha256 "d569e64f2349ea476f9df7509ea7da81f409e251ca3df3989f052a77e7201ea8"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vde9a538/quizalto-darwin-amd64"
      sha256 "bdd0300ce1388a395eb04bdd69eebeb1ed0ddfea35618b64964febbdc7795f87"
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
