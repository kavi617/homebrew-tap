cask "gambitum" do
  version "1.2.1"
  sha256 "02db2654d4699a3c1639237e052b054d5af65c1b6d1550598994cb9508b2d5ab"

  url "https://afkqnlkag5ud5vya.public.blob.vercel-storage.com/Gambitum-#{version}-macOS-universal.dmg",
      verified: "afkqnlkag5ud5vya.public.blob.vercel-storage.com/"
  name "Gambitum"
  desc "Focused offline chess database and analysis studio"
  homepage "https://gambitum.vercel.app/"

  livecheck do
    url :homepage
    regex(/Version\s+(\d+(?:\.\d+)+)/i)
  end

  # The app targets macOS 12.0 (Monterey).
  depends_on macos: :monterey

  app "Gambitum.app"

  # No zap stanza on purpose: the chess library lives in Application Support
  # and is intentionally kept when the app is removed.
end
