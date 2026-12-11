class Steamcompat < Formula
  desc "Manage Steam compatdata (Proton prefixes) with real game names"
  homepage "https://github.com/preciziei/steamcompat"
  url "https://github.com/preciziei/steamcompat/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "791e84c0f4fbe9170279e758492951e89c3dd533851ee1750a125f7d9a4795c6"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "steamcompat"
  end

  test do
    assert_match "steamcompat #{version}", shell_output("#{bin}/steamcompat --version")
    (testpath/"steamapps/compatdata/12345/pfx").mkpath
    (testpath/"steamapps/appmanifest_12345.acf").write <<~ACF
      "AppState"
      {
        "appid"  "12345"
        "name"   "Test Game"
      }
    ACF
    output = shell_output("#{bin}/steamcompat --offline --dir #{testpath}/steamapps/compatdata list")
    assert_match "Test Game", output
  end
end
