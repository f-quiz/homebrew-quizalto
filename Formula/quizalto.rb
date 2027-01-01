class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "aa54a98"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vaa54a98/quizalto-darwin-arm64"
      sha256 "e42f090f44326a158ef2e47bf024f8d9bac244c72451ab1430c1178abcc49a03"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vaa54a98/quizalto-darwin-amd64"
      sha256 "f9fda3e747513c21fa91cf64efacaa82c587c79d35efc22e54ea0de4e05e96d8"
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
