class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.17.1"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.17.1/craft-darwin-arm64.gz"
      sha256 "58ea83fe6554719f0412de91317f2f44f0b3dbf6be3510e431ad9642767df2c9"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.17.1/craft-linux-arm64.gz"
      sha256 "6712aa4c415146360066b0e26b829b34365a84af5b43e8c0601299bf83431966"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.17.1/craft-linux-x64.gz"
      sha256 "1d48557a10bf0a8e451957a458f7c6324e8a4ffa9f27b0a9abefb1a054f98875"
    else
      raise "Unsupported Linux CPU architecture"
    end
  else
    raise "Unsupported operating system"
  end

  def install
    bin.install Dir["craft-*"].first => "craft"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craft --version").chomp
  end
end
