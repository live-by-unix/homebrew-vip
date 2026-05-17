class VipEditor < Formula
  desc "Special TUI Text Editor Factorial Program"
  homepage "https://github.com/live-by-unix/homebrew-vip"
  url "https://github.com/live-by-unix/homebrew-vip/archive/refs/heads/main.zip"
  sha256 :no_check # Since it's your own tap pulling from main, we can skip the strict hash check for now
  license "BSD-3-Clause"

  depends_on "python@3"

  def install
    # This takes vip.py from your repo and installs it as the executable 'vip-editor'
    bin.install "vip.py" => "vip-editor"
  end

  test do
    assert_predicate bin/"vip-editor", :exist?
  end
end
