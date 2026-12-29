cask "mergetether" do
  version "2.2.2"
  sha256 "2628e9d1264e1a8e20464f0b9666a84918fc08a07a78fc4a2b3a66d5ed7bf7f7"

  url "https://github.com/vapor-pawelw/merge-tether/releases/download/v2.2.2/MergeTether.dmg"
  name "MergeTether"
  desc "Menu-bar app that surfaces your GitLab to-do inbox via the glab CLI"
  homepage "https://github.com/vapor-pawelw/merge-tether"

  auto_updates true
  depends_on formula: "glab"
  depends_on macos: ">= :sonoma"

  app "MergeTether.app"

  preflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{staged_path}/MergeTether.app"]
  end

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MergeTether.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Caches/com.vaporpw.MergeTether",
    "~/Library/Preferences/com.vaporpw.MergeTether.plist",
  ]
end
