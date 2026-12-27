class Codevim < Formula
  desc "Terminal code editor with JetBrains-style shortcuts and refactorings"
  homepage "https://github.com/afraprg/codevim"
  url "https://github.com/afraprg/codevim/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "c54628cf468983638183f2ef8fc605894bd875b6ac1ca14f7b718984ef11f93c"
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
