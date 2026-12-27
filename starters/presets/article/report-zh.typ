#import "rosepine/writing.typ": style, report, metric, bar
#let rp = style(lang: "zh", night: false)
#show: report.with(
  rp, title: "++PROJECT-TITLE-ZH++", series: [技术报告　\/　排版工程　　TR–01],
  byline: [编译时间对照实验 · 图文排版组 #h(1fr) ++YEAR++-++MONTH++-++DAY++],
)

#grid(columns: (1fr, 1fr, 1fr),
  metric(rp, [4.8 s], [首次构建]),
  metric(rp, [1.2 s], [再次构建]),
  metric(rp, [75%], [耗时降幅]),
)

= 实验问题
编辑一份包含 24 页正文和 6 张矢量图的文稿时，哪些文件需要重新编译？我们用一组示例数据比较三种改动对等待时间的影响。

= 实验设计
固定编译器、字体和输入文件。每次只改变一个条件，每组重复五次，按中位数记录从启动到写出 PDF 的时间。计时包含生成目录和更新交叉引用。

= 结果
#bar(rp, [完整构建], 100%, [4.8 s])
#bar(rp, [更换插图], 62.5%, [3.0 s])
#bar(rp, [修改文字], 25%, [1.2 s], accent: true)
#text(size: .9em, fill: rp.muted)[图 1　各场景的构建时间。横轴从零开始，最长条为 4.8 秒。]

修改一行文字后，构建时间从 4.8 秒降至 1.2 秒。替换插图耗时 3.0 秒，处于两者之间。

= 建议与限制
写作时保留编译缓存，交付前再运行一次完整构建。以上数字仅用于示范报告版式。复现实验时，应记录机器配置、编译器版本与缓存状态。
