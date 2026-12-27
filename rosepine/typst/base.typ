// Shared typography and colors for all starters.
#let tint(rp, accent, amount) = color.mix(
  (accent, amount), (rp.page, 100% - amount), space: rgb,
)

#let style(lang: "en", night: false) = {
  let mode = sys.inputs.at("mode", default: "auto")
  let colors = if mode == "night" or (mode == "auto" and night) {
    (page: rgb("191724"), cover: rgb("191724"), ink: rgb("e0def4"),
     muted: rgb("b1adc9"), pine: rgb("9ccfd8"), iris: rgb("c4a7e7"),
     love: rgb("eb6f92"), rose: rgb("ebbcba"), gold: rgb("f6c177"))
  } else {
    (page: white, cover: rgb("faf4ed"), ink: rgb("575168"),
     muted: rgb("706b84"), pine: rgb("286983"), iris: rgb("7c6c92"),
     love: rgb("9d5f76"), rose: rgb("d7827e"), gold: rgb("ea9d34"))
  }
  let zh = lang == "zh"
  let latin = "New Computer Modern"
  (
    ..colors, lang: lang, zh: zh,
    font: if zh { (latin, "STZhongsong") } else { latin },
    rule: tint(colors, colors.ink, 22%),
  )
}

#let today(rp) = datetime.today().display(
  if rp.zh { "[year] 年 [month padding:none] 月 [day padding:none] 日" }
  else { "[month repr:long] [day padding:none], [year]" }
)
