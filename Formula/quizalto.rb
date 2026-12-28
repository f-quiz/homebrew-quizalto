class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "089426c"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v089426c/quizalto-darwin-arm64"
      sha256 "ee2dd8df62c37c02406ec0f6c0d8273b01009f3a9105e1be46d48aa0c1a30647"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v089426c/quizalto-darwin-amd64"
      sha256 "b72ed214b85b5ab8d21684dd52290801f5a9e825c4ec5b63b7ec25d22408f751"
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
