cask "diffside" do
  version "0.3.0"
  sha256 "470c758988d97ae1963cf84946f4fc5934c91e6a88f968ec6fbce9fb5a356a5a"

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
