class Envup < Formula
  desc "Synchronize environment variables across shells and user sessions"
  homepage "https://github.com/Norman-pong/envup"
  url "https://static.crates.io/crates/envup/envup-0.4.1.crate"
  sha256 "7b576673eced529733153a0213ae9920a16674cedea5ace40fedbc84923f4c8d"
  license "MIT"

  livecheck do
    url "https://crates.io/api/v1/crates/envup"
    strategy :json do |json|
      json.dig("crate", "max_stable_version")
    end
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "envup #{version}", shell_output("#{bin}/envup --version").strip
    assert_equal "envup #{version}", shell_output("#{bin}/envup version").strip

    ENV["ENVUP_CONFIG_DIR"] = (testpath/"config").to_s
    (testpath/"import.sh").write("export HOMEBREW_ENVUP_TEST='homebrew-ok'\n")
    output = shell_output("#{bin}/envup import bash --dry-run --json #{testpath}/import.sh")
    assert_match '"ok":true', output
    assert_match '"added":1', output
    refute_path_exists testpath/"config"
  end
end
