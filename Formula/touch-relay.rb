class TouchRelay < Formula
  desc "Run tasks from another Mac with Claude, after Touch ID approval"
  homepage "https://github.com/juliangodfreybird-rgb/touch-relay"
  url "https://github.com/juliangodfreybird-rgb/touch-relay/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "f80c034fe1bd15dbc4480f1c20d0f57a4129949738a3c6487702747f910bf6c8"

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
