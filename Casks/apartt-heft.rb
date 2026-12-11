cask "apartt-heft" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "833b5fe177f86de640f976768f5b4769cfa2106bb3f18946267244fae5e29d17",
         intel: "8eb148978a167e15a17a3f6520dd90533ff1a508bb9067d8d96a601ab122ba9d"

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
