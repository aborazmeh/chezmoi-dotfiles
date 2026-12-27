return {
  {
    "epwalsh/pomo.nvim",
    version = "*",
    lazy = true,
    cmd = {
      "TimerStart",
      "TimerStop",
      "TimerRepeat",
      "TimerHide",
      "TimerShow",
      "TimerPause",
      "TimerResume",
      "TimerSession",
    },
    dependencies = { "rcarriga/nvim-notify" },
    opts = {
      sessions = {
        pomodoro = {
          { name = "Work", duration = "25m" },
          { name = "Short Break", duration = "5m" },
          { name = "Work", duration = "25m" },
          { name = "Short Break", duration = "5m" },
          { name = "Work", duration = "25m" },
          { name = "Long Break", duration = "15m" },
        },
      },
    },
  },
}
