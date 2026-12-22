return {
      "nvim-lualine/lualine.nvim",
      opts = function()
        local function cwd_name()
          return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
        end

        return {
          options = {
            theme = "auto",
            globalstatus = true,
            component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "" },
          },
          sections = {
            lualine_a = {
              { "mode", icon = "" },
            },
            lualine_b = {
                {"branch", icon = ""},
                "diff",
              -- { "filename", path = 0, icon = "󰈔" },
                "buffers",
            },
            lualine_c = {},
            lualine_x = {},
            lualine_y = {
              {
                cwd_name,
        	icon = "󰉋",
        	color = { fg = "#1e1e2e", bg = "#f38ba8", gui = "bold" },
        	separator = { left = "" },
              },
            },
            lualine_z = {
              {
                "progress",
        	icon = "",
        	color = { fg = "#1e1e2e", bg = "#a6e3a1", gui = "bold" },
                separator = { left = "" },
              },
            },
          },
        }
      end,
    }
