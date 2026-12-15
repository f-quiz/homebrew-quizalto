class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "8bfd8f2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v8bfd8f2/quizalto-darwin-arm64"
      sha256 "cd7e5231133c8b4ac762239330e128d016154b971561e5d14cfc747d197b65b0"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v8bfd8f2/quizalto-darwin-amd64"
      sha256 "e8508316300f2bc8957e965ccd8cd384403ab3ae4c54a963a57a0daf321df47d"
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
