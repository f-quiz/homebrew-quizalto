class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "3abb933"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v3abb933/quizalto-darwin-arm64"
      sha256 "85f8d28d372339d529a162aad7ce9014bf87da418fb70aef9042615f7a1111fd"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v3abb933/quizalto-darwin-amd64"
      sha256 "83f11b73dda8365d0184cade3460cac348cde56dcbe30b417e3b21eed1154638"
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
