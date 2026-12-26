class Codevim < Formula
  desc "Terminal code editor with JetBrains-style shortcuts and refactorings"
  homepage "https://github.com/afraprg/codevim"
  url "https://github.com/afraprg/codevim/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "213f11b90d2391d2472d0b821dfc5c5f93062420df990ff4a81be572402869b1"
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
