class Bootsmith < Formula
  desc "Writes bootable Windows XP/7 install USB sticks on Apple Silicon macOS"
  homepage "https://github.com/jma24/bootsmith"
  url "https://github.com/jma24/bootsmith/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "39fde0c9806e0c52309fd14366d099e6b89a5e85a433e9c6ee08b52f1a23ef24"
  license "MIT"
  head "https://github.com/jma24/bootsmith.git", branch: "main"

  depends_on "rust" => :build

  def install
    # Workspace has a second bin (bootsmith-eval, an internal smoke-test
    # tool); ship only the bootsmith CLI.
    system "cargo", "install", *std_cargo_args(path: "crates/bootsmith"),
           "--bin", "bootsmith"
  end

  test do
    assert_match "bootsmith #{version}", shell_output("#{bin}/bootsmith --version")
  end
end
