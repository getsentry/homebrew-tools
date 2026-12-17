class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.21.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.21.0/craft-darwin-arm64.gz"
      sha256 "25e38ccfc69adbbbfc04edf1f91eabde06525cd9f586b78d6119e1210575fb13"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.21.0/craft-linux-arm64.gz"
      sha256 "880c7e0492f107f9b773b2230cf2a5beb1f3a344b7884498d438fae57306f00d"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.21.0/craft-linux-x64.gz"
      sha256 "63ffd96bfc8a9c93be532b5d84a0389f5161984987975fc863493ec5bb08ed04"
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
