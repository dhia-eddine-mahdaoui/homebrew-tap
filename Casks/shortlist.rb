cask "shortlist" do
  version "0.1.1"
  sha256 "53fe7fcb4bf21edfa7f637441f91d569cc205d434980305ee2f77ad349866995"

  url "https://github.com/dhia-eddine-mahdaoui/shortlist/releases/download/v#{version}/Shortlist-macos.dmg"
  name "Shortlist"
  desc "Job-search tracker with a local MCP server for AI assistants"
  homepage "https://github.com/dhia-eddine-mahdaoui/shortlist"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Shortlist.app"

  # The app is not notarized yet; without this macOS reports it as "damaged".
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Shortlist.app"]
  end
end
