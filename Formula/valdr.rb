class Valdr < Formula
  desc "Valdr CLI for project orchestration"
  homepage "https://github.com/projectviking-ai/valdr"
  version "0.4.4"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/projectviking-ai/valdr-releases/releases/download/v0.4.4/valdr-v0.4.4-macos-arm64.tar.gz"
    sha256 "ef629bf1ca8f1eebde40aaa30f1a45224367eaa41a54f8365f29edb68560795c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/projectviking-ai/valdr-releases/releases/download/v0.4.4/valdr-v0.4.4-linux-arm64.tar.gz"
      sha256 "d9f4729e558b7a13afd9d9870547fe7c004f6f89dcbf15894b9951d08bc4acd6"
    elsif Hardware::CPU.intel?
      url "https://github.com/projectviking-ai/valdr-releases/releases/download/v0.4.4/valdr-v0.4.4-linux-x64.tar.gz"
      sha256 "4ebd4d64571f8e6622e1b5992447e413f006a6fd29e78de6124b4daf943eef7d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install libexec/"bin/valdr"
  end

  test do
    assert_match "valdr ", shell_output("#{bin}/valdr version")
  end
end
