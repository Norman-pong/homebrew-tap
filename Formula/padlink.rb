class Padlink < Formula
  desc "Turn a HarmonyOS phone into a wireless keyboard and touchpad"
  homepage "https://github.com/Norman-pong/padlink"
  url "https://github.com/Norman-pong/padlink/archive/refs/tags/v1.6.2.tar.gz"
  sha256 "d75cc22c37864612ce6a8fea78f5047917696693cd6c51cc23def53063d55973"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/Norman-pong/padlink.git"
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    cd "daemon" do
      system "go", "mod", "download"
    end
  end

  def install
    cd "daemon" do
      ENV["CGO_ENABLED"] = OS.mac? ? "1" : "0"
      ldflags = %W[-s -w -X main.daemonVersion=#{version}]
      system "go", "build", *std_go_args(ldflags:, output: bin/"padlinkd"), "./cmd/padlinkd"

      ENV["CGO_ENABLED"] = "0"
      ldflags = %W[-s -w -X main.ctlVersion=#{version}]
      system "go", "build", *std_go_args(ldflags:, output: bin/"padlinkctl"), "./cmd/padlinkctl"
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/padlinkd --version").strip
    assert_match "padlinkctl", shell_output("#{bin}/padlinkctl uninstall --help 2>&1")
  end
end
