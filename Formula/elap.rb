class Elap < Formula
  desc "Fully disable the MacBook built-in display while an external monitor is in use"
  homepage "https://github.com/LightC0de/elap"
  url "https://github.com/LightC0de/elap/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "FILL_IN_AFTER_RELEASE"
  license "MIT"
  head "https://github.com/LightC0de/elap.git", branch: "main"

  depends_on :macos
  depends_on xcode: ["15.0", :build]

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/elap"
  end

  test do
    out = shell_output("#{bin}/elap --version")
    if head?
      assert_match(/\d+\.\d+\.\d+/, out)
    else
      assert_match version.to_s, out
    end
  end
end
