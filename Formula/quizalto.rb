class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "8e99981"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v8e99981/quizalto-darwin-arm64"
      sha256 "dd52877c7b877b81b78a5d4bd6ecbe39cf979749a7ff721e7662a46d44a35f74"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v8e99981/quizalto-darwin-amd64"
      sha256 "fdfe22d4f42c016dde0c3d3536ff6b8eb0b91559709e038743592d9b45f4a984"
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
