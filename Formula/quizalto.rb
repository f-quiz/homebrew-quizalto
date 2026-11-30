class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "46a577e"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v46a577e/quizalto-darwin-arm64"
      sha256 "772cfa7a61899d88129ae51699529fa967c58330668999e0c1a7ec370c14b990"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v46a577e/quizalto-darwin-amd64"
      sha256 "ecdf555b665ba1c6599d1c2957726b93fed0a00cb8deecfbd10c82904da2a78f"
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
