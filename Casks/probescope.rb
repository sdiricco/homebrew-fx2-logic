cask "probescope" do
  version "0.1.0"
  sha256 "8d788ffae4d7221407d7cc4821cc5c67b728d3a0d554e196efd5171fe7bf0cfc"

  # Universal binary (Apple silicon + Intel), signed with a Developer ID and
  # notarized by Apple.
  url "https://github.com/sdiricco/probescope/releases/download/v#{version}/Probescope_#{version}_universal.dmg"
  name "Probescope"
  desc "Fast logic analyzer and oscilloscope app for FX2 analyzers and sigrok devices"
  homepage "https://sdiricco.github.io/probescope/"

  # Acquisition goes through sigrok-cli (fx2lafw and the other sigrok drivers).
  depends_on formula: "sigrok-cli"
  depends_on macos: ">= :big_sur"

  app "Probescope.app"

  zap trash: "~/Library/Saved Application State/io.github.sdiricco.probescope.savedState"
end
