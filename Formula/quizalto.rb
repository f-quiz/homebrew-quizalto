class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "8affcf0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v8affcf0/quizalto-darwin-arm64"
      sha256 "660f19aae1143843548594e0bfff2ef0f032540191e3dbe057968a035c431555"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v8affcf0/quizalto-darwin-amd64"
      sha256 "0ff794a60fe399ddac445bf221cd44f82ca1474fef2b5792701ae65e6a559a64"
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
