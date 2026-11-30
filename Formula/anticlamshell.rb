class Anticlamshell < Formula
  desc "Sleep a MacBook the moment its lid closes, even with an external display"
  homepage "https://github.com/franciscolourenco/anticlamshell"
  url "https://github.com/franciscolourenco/anticlamshell/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d0bc7fc30ada639c1ff224eb89767966409e9c72a97315c04c6fa60ea65f9c9e"
  license "MIT"
  head "https://github.com/franciscolourenco/anticlamshell.git", branch: "main"

  depends_on :macos

  on_macos do
    depends_on macos: :monterey
  end

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/anticlamshell"
  end

  service do
    run opt_bin/"anticlamshell"
    keep_alive true
    process_type :interactive
    log_path var/"log/anticlamshell.log"
    error_log_path var/"log/anticlamshell.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anticlamshell --version")
    assert_match "sleep on lid close", shell_output("#{bin}/anticlamshell --help")
  end
end
