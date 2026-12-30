return {
     'nvim-lualine/lualine.nvim',
     config = function()
	     local custom_lualine = require"lualine.themes.gruvbox_dark"
	     require("lualine").setup {
	      options = { theme = custom_lualine },
          sections = {
                  lualine_a = { 'mode' },
                  lualine_b = {
                          {
                                  'hostname',
                                  icon = '󰆧',
                                  color = { fg = '#A89984', bg = '#1D2021' },
                                  separator = {  left = '', right = ''},
                          },
                  },
                  lualine_c = { 'branch', 'diff', 'filename'},
                  lualine_x = { 'encoding', 'filetype' },
                  lualine_y = { 'progress' },
                  lualine_z = { 'location' },
          },
	     }
     end,
     dependencies = { 'kyazdani42/nvim-web-devicons', opt = true }
}
