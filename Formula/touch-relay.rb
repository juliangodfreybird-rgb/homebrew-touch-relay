class TouchRelay < Formula
  desc "Run tasks from another Mac with Claude, after Touch ID approval"
  homepage "https://github.com/juliangodfreybird-rgb/touch-relay"
  url "https://github.com/juliangodfreybird-rgb/touch-relay/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "4c17e96c83c56ce07cffb66f4e6bdd2b41f40b192c2884c4b5056b6619e33210"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    system "./build.sh", "ship"
    prefix.install "build/TouchRelay.app"
    bin.install "build/relay-gate", "relay-send", "touch-relay-setup"
  end

  service do
    run opt_prefix/"TouchRelay.app/Contents/MacOS/TouchRelay"
    keep_alive false
  end

  def caveats
    <<~EOS
      On the Mac that approves and runs tasks, run:
        touch-relay-setup
    EOS
  end

  test do
    assert_match "invalid", pipe_output("#{bin}/relay-gate", "{}", 1)
  end
end
