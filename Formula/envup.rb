class Envup < Formula
  desc "Synchronize environment variables across shells and user sessions"
  homepage "https://github.com/Norman-pong/envup"
  url "https://static.crates.io/crates/envup/envup-0.6.0.crate"
  sha256 "8784b8aee7e6998ec38e7893c8f478cc283c3dc3bba89dc0fc73a3f565994635"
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
