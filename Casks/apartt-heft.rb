cask "apartt-heft" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "7bb3a3c6abf8a553f82f875f8b6f85e367dbd6a456e208a981f2ab49e1d80460",
         intel: "e70da0b1490286e957bc9964d1b700aec6e581030db4c9a8184644ec19cc9421"

  url "https://github.com/Thisistevin/apartt-heft/releases/download/v#{version}/Apartt-Heft-#{version}-#{arch}.zip"
  name "Apartt Heft"
  desc "Sketches desenhados à mão, boards kanban e notas Markdown num vault local"
  homepage "https://github.com/Thisistevin/apartt-heft"

  depends_on macos: ">= :big_sur"

  app "Apartt Heft.app"

  # O app é open source e não é assinado/notarizado pela Apple.
  # Removemos os atributos estendidos (quarentena) para o Gatekeeper não bloquear a abertura.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/Apartt Heft.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Apartt Heft",
    "~/Library/Preferences/com.apartt.heft.plist",
    "~/Library/Saved Application State/com.apartt.heft.savedState",
  ]
end
