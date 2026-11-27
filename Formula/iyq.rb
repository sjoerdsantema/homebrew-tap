class Iyq < Formula
  desc "Interactive yq: browse YAML/JSON as a collapsible tree and get the yq path"
  homepage "https://github.com/sjoerdsantema/iyq"
  url "https://github.com/sjoerdsantema/iyq/archive/refs/tags/v0.0.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on "go" => :build
  depends_on "yq"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iyq --version")
  end
end
