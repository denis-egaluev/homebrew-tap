cask "diffside" do
  version "0.1.0-beta"
  sha256 "bcde75ccda18eed0fbebdac096a6c24c8de77c650314e3f1793e52a7466f9d36"

  url "https://github.com/denis-egaluev/diffside/releases/download/v#{version}/Diffside-#{version}-source.zip"
  name "Diffside"
  desc "Review local Git changes and discuss them with coding agents"
  homepage "https://github.com/denis-egaluev/diffside"

  depends_on macos: :sequoia

  app "Diffside.app"
  command_wrapper "diffside-mcp", executable: "#{appdir}/Diffside.app/Contents/MacOS/diffside-mcp"
  command_wrapper "diffside",
                  executable: "/bin/bash",
                  args:       ["#{staged_path}/Diffside-#{version}/scripts/homebrew-launcher.sh"],
                  env:        { DIFFSIDE_HOMEBREW_APP: "#{appdir}/Diffside.app" }

  preflight_steps do
    run "/bin/bash", args: ["{{staged_path}}/Diffside-{{version}}/scripts/build-with-clt.sh", "{{temp}}/build"]
    move "build/Diffside.app", "Diffside.app", source_base: :temp, target_base: :staged_path
  end

  caveats <<~EOS
    Diffside builds locally using Apple's Command Line Tools.
    Open Diffside in Applications or use diffside . to review the current repository.
    Quit Diffside before upgrading and restart connected MCP clients afterwards.
  EOS
end
