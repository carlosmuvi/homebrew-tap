cask "pr-review-toolbar" do
  version "1.0.0"
  sha256 :no_check # Updated automatically on release

  url "https://github.com/carlosmuvi/pr-review-toolbar/releases/download/v#{version}/PRReviewToolbar.zip"
  name "PR Review Toolbar"
  desc "macOS menu bar app for AI-powered GitHub PR reviews using Claude"
  homepage "https://github.com/carlosmuvi/pr-review-toolbar"

  depends_on formula: "gh"

  app "PRReviewToolbar.app"

  zap trash: [
    "~/Library/Preferences/com.prreviewtoolbar.PRReviewToolbar.plist",
  ]
end
