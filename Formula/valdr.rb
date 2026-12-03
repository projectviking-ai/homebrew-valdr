class Valdr < Formula
  desc "Valdr CLI for project orchestration"
  homepage "https://github.com/projectviking-ai/valdr"
  version "0.4.3"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/projectviking-ai/valdr-releases/releases/download/v0.4.3/valdr-v0.4.3-macos-arm64.tar.gz"
    sha256 "19195ecb7e2cf52674456d56f997496baa38712029a9870e0b6928eeca3a0d82"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/projectviking-ai/valdr-releases/releases/download/v0.4.3/valdr-v0.4.3-linux-arm64.tar.gz"
      sha256 "777ba657b7eaa9d5aa6a503f6541a92c23ab975fca31c7e63cc11fc0f6d4ea0d"
    elsif Hardware::CPU.intel?
      url "https://github.com/projectviking-ai/valdr-releases/releases/download/v0.4.3/valdr-v0.4.3-linux-x64.tar.gz"
      sha256 "7d83932760b482bdfee929b4126435594107d76cf8d29f093a02bed41cbd364a"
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
