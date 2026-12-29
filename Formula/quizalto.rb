class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "00a8f67"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v00a8f67/quizalto-darwin-arm64"
      sha256 "e19ec5e33252077306ce71f8c6c44c8f50bcd1ec0b18a1517b546cfff2c81147"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v00a8f67/quizalto-darwin-amd64"
      sha256 "ad0e2ea7030549c70374b3849e03335dfb026fb055120c20252a311f79eb135c"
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
