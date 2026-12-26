class Tricut < Formula
  desc "AI Agent & MCP Full-Stack Security Auditor with Lethal Trifecta Min-Cut Hardening"
  homepage "https://github.com/S3096/tricut"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/S3096/tricut/releases/download/v#{version}/tricut_#{version}_darwin_arm64.tar.gz"
      sha256 "c3fad2f91f4ecd9a86f006437aaa5dc458eb36af6d301b95a1670f7a5883f6b8"
    else
      url "https://github.com/S3096/tricut/releases/download/v#{version}/tricut_#{version}_darwin_amd64.tar.gz"
      sha256 "1f2611cea4af0148bdaa9d432d6c0a80facba715361c614d08252b2293621d88"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/S3096/tricut/releases/download/v#{version}/tricut_#{version}_linux_arm64.tar.gz"
      sha256 "f8c72e3bd10a7c0c6d5784b4567b974e4284b7ac5c8a531e5f39a0a67c0d34ba"
    else
      url "https://github.com/S3096/tricut/releases/download/v#{version}/tricut_#{version}_linux_amd64.tar.gz"
      sha256 "bd97917167bfd54950aaaa254a88ef2ee67b88b657ea3440af37f9c40fe83668"
    end
  end

  def install
    bin.install "tricut"
  end

  test do
    assert_match "tricut", shell_output("#{bin}/tricut version")
    assert_match "80/80", shell_output("#{bin}/tricut redteam")
  end
end
