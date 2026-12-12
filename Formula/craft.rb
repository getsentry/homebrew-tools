class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.18.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.18.0/craft-darwin-arm64.gz"
      sha256 "cbc9eeec365e2cc7faf2bf743d51d699e9d2ce5d1a31e157bb3854e8fc5ffcc7"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.18.0/craft-linux-arm64.gz"
      sha256 "2751d7890e3511ac977e37815b01e67c75c2adf434cd1fd2758568ba9a92ec45"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.18.0/craft-linux-x64.gz"
      sha256 "f52d4cfc8a562d413d9e88e1acb0130bab74af574c57fc7c4004f04bdeec8691"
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
