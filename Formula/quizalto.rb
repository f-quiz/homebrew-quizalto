class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "f005100"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vf005100/quizalto-darwin-arm64"
      sha256 "203cdc77ef1fb6fa0956347f9ea8c06f527590dcd7f96d506bc0d7152ce016c5"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vf005100/quizalto-darwin-amd64"
      sha256 "46f3fdcd168206891e2b7d55a58b75091bb93d123bf0b4f550345de6c27f108f"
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
