class Codevim < Formula
  desc "Terminal code editor with JetBrains-style shortcuts and refactorings"
  homepage "https://github.com/afraprg/codevim"
  url "https://github.com/afraprg/codevim/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "4a94b2cbf3e12d4f79078b61c9b62434c5d379563be559a09e76e85146a265ab"
  license "MIT"
  head "https://github.com/afraprg/codevim.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-s -w -X codevim/internal/app.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/codevim"
  end

  test do
    assert_match "codevim #{version} ", shell_output("#{bin}/codevim --version")
  end
end
