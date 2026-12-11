cask "apartt-heft" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "f813848c111f14b93446ff51337e9b665be0cdf1d36c9ce449cb86d98e1fb98c",
         intel: "faf13a6c4a8eb97b7016de53a45067bf87706c9bff779fdf6018f59a58c10c3e"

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
