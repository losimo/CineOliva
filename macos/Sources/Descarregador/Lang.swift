// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import Foundation
import SwiftUI

/// Text traduït. La clau és el text en català; les traduccions són a lang/<idioma>.strings
/// (build-app.sh les copia a l'app). macOS tria l'idioma del sistema, i si no el tenim, l'anglès.
/// Per forçar-ne un:  open "Descarregador de vídeos.app" --args -AppleLanguages '(fr)'
/// Els valors es marquen %@ (o %1$@, %2$@... si n'hi ha més d'un, perquè es puguin reordenar).
func L(_ key: String, _ args: CVarArg...) -> String {
    let s = Bundle.main.localizedString(forKey: key, value: key, table: nil)
    return args.isEmpty ? s : String(format: s, arguments: args)
}

/// Àrab i persa s'escriuen de dreta a esquerra: la finestra s'ha de girar. macOS no ho fa sol
/// quan l'idioma només s'ha triat per a aquesta app (Configuració → Idioma i regió → Apps).
let appLayoutDirection: LayoutDirection = {
    let lang = Bundle.main.preferredLocalizations.first ?? "en"
    return Locale.Language(identifier: lang).characterDirection == .rightToLeft ? .rightToLeft : .leftToRight
}()
