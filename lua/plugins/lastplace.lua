-- plugins/lastplace.lua
return {
  {
    "nvim-lastplace",
    dir = "~/projects/lua/nvim-lastplace",
    event = "BufReadPost",
    config = function() require("nvim-lastplace").setup() end,
  },
}
