class SentryCliAT3 < Formula
  desc "Sentry command-line client for some generic tasks"
  homepage "https://github.com/getsentry/sentry-cli"
  version "3.8.3"
  license "FSL-1.1-MIT"
  if OS.mac?
    url "https://downloads.sentry-cdn.com/sentry-cli/3.8.3/sentry-cli-Darwin-universal"
    sha256 "c3644246e3d1dd8115921ecf439168d486b5fd945f3f0f44377288936fb13fa6"
  elsif OS.linux?
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.3/sentry-cli-Linux-aarch64"
        sha256 "6ee731f3234e7c0fc2b427201cb98ef3042159752adb8c7de3c669e4eef2076f"
      else
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.3/sentry-cli-Linux-armv7"
        sha256 "3774bf3ae859035510a10ae0457063ec41491e3388f17f58376289df639b25ae"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.3/sentry-cli-Linux-x86_64"
        sha256 "121b4e2464352b77a4c6883b0763a04f829c2ac721d10636b005b1f00aeedf4a"
      else
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.3/sentry-cli-Linux-i686"
        sha256 "4a87c14db5816d8e2405d5d7b0aa6dd78143b0460e62cad420fc12ab57e49803"
      end
    else
      raise "Unsupported architecture"
    end
  else
      raise "Unsupported operating system"
  end
  def install
    bin.install Dir["sentry-cli-*"].first => "sentry-cli"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/sentry-cli --version").chomp
  end
end
