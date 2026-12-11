cask "apartt-heft" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "7e73ddad3aea0ca9d6d9042ba8162e251a5e560700d8053ba297ca0ccf4c1d0e",
         intel: "e726ff3b1219c698d49021dcf0727531d575134c7b883f223a834300d765ea59"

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
