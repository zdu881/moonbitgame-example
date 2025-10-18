
///|
///|
enum Msg {
  Noop
}

///|
struct Model {
  dummy : Int
}

///|
fn update(msg : Msg, model : Model) -> (@tea.Cmd[Msg], Model) {
  (@tea.none(), model)
}

///|
fn view(model : Model) -> @html.Html[Msg] {
  @html.div(class="min-h-screen flex items-center justify-center bg-gradient-to-b from-sky-200 via-indigo-200 to-purple-200", [
    @html.div(class="w-[820px] h-[560px] bg-white/80 backdrop-blur-md rounded-2xl shadow-2xl flex flex-col overflow-hidden", [
      // header
      @html.div(class="flex-none p-4 border-b border-white/30 bg-gradient-to-r from-white/60 to-transparent", [
        @html.h1(class="text-2xl font-semibold text-gray-800", [@html.text("Rabbit-TEA: Demo Game")])
      ]),

      // game area (center)
      @html.div(class="flex-1 flex items-center justify-center p-6", [
        @html.div(class="w-[680px] h-[360px] bg-gradient-to-br from-slate-50 to-slate-100 border-2 border-dashed border-gray-300 rounded-lg flex items-center justify-center", [
          @html.div(class="text-center text-gray-500", [
            @html.h2(class="text-xl font-medium mb-2", [@html.text("Game Area")]),
            @html.p([@html.text("游戏逻辑未实现 — 这里只是界面占位")])
          ])
        ])
      ]),

      // footer with description and controls
      @html.div(class="flex-none p-4 bg-white/50 border-t border-white/30", [
        @html.div(class="max-w-full text-sm text-gray-700 space-y-2", [
          @html.p([@html.text("介绍：这是一个基于 MoonBit + Rabbit-TEA 的小游戏 UI 模板。你可以在这里实现你的游戏逻辑，例如渲染角色、处理输入和计分。")]),
          @html.p([@html.text("操作说明：")]),
          @html.ul([@html.li([@html.text("- 点击或按键操作（未实现）")]), @html.li([@html.text("- 将逻辑放到 update 函数并触发渲染")])])
        ])
      ])
    ])
  ])
}

///|
fn main {
  let model = { dummy: 0 }
  @tea.startup(model~, update~, view~)
}


