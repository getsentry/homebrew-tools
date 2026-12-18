class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.22.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.22.0/craft-darwin-arm64.gz"
      sha256 "ddd0f3cf6d1a379527e9ba11bd1de96d94bcfc4a79ba406b7725a2b13c0f1df8"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.22.0/craft-linux-arm64.gz"
      sha256 "e0fe90f25fb2803717786fbbe877473079544afdbface9b5ae411275ae42e93f"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.22.0/craft-linux-x64.gz"
      sha256 "eeede10d07df03b31c3bfac2de8904229f0792ed27efe21370c4b4289cbaec23"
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
