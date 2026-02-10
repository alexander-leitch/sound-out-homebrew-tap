class SoundOut < Formula
  desc "A macOS tool to change audio output source of applications"
  homepage "https://github.com/your-username/sound-out"
  url "file:///Users/alexanderleitch/Code/2026-02-10-sound-out/sound-out-0.1.0.tar.gz"
  sha256 "ad492ea46233e1ce30e6c2b027d20bf4b64d8d754f1795308e5ee9d28a916410"
  version "0.1.0"
  license "MIT"

  depends_on "rust" => :build
  depends_on "switchaudio-osx"

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "sound-out"
  end

  test do
    system "#{bin}/sound-out", "--help"
    system "#{bin}/sound-out", "list-devices"
  end
end