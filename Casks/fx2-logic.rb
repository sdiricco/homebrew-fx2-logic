cask "fx2-logic" do
  version "0.1.0"
  sha256 "8d788ffae4d7221407d7cc4821cc5c67b728d3a0d554e196efd5171fe7bf0cfc"

  # Universal binary (Apple silicon + Intel), signed with a Developer ID and
  # notarized by Apple.
  url "https://github.com/sdiricco/fx2-logic/releases/download/v#{version}/FX2-Logic_#{version}_universal.dmg"
  name "FX2 Logic"
  desc "Fast logic analyzer app for cheap 8-channel FX2 analyzers"
  homepage "https://sdiricco.github.io/fx2-logic/"

  # Acquisition goes through sigrok's fx2lafw driver.
  depends_on formula: "sigrok-cli"
  depends_on macos: ">= :big_sur"

  app "FX2 Logic.app"

  zap trash: "~/Library/Saved Application State/io.github.sdiricco.fx2logic.savedState"
end
