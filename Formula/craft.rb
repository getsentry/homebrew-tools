class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.18.1"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.18.1/craft-darwin-arm64.gz"
      sha256 "402f07e31d3dfe63f6419bd1b81f6cf3c2b1e8f658880a342caf5d91522cc94b"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.18.1/craft-linux-arm64.gz"
      sha256 "7936319dc1e60f7fb3784a5f789196e8b8c123aa6078b86164acc3edfa4d5b9d"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.18.1/craft-linux-x64.gz"
      sha256 "e6727ef67bc70307589514dfd60d68b5669f5aaefac8e951b9834909c6479e19"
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
