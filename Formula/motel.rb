class Motel < Formula
  desc "In-memory OpenTelemetry server with querying and TUI visualization"
  homepage "https://github.com/jasonwmiller/motel"
  url "https://github.com/jasonwmiller/motel.git",
    tag: "v0.1.0",
    revision: "20c5eb2004e50e547304eea945a475823bffc57b"
  license "MIT"
  head "https://github.com/jasonwmiller/motel.git", branch: "main"

  depends_on "rust" => :build
  depends_on "protobuf" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "motel", shell_output("#{bin}/motel --help")
  end
end
