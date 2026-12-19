return {
  {
    "folke/sidekick.nvim",
    opts = {
      debug = false,
      nes = {
        diff = {
          show = "cursor",
        },
      },
      cli = {
        picker = "fzf-lua",
        mux = {
          enabled = true,
          create = "terminal",
        },
        win = { layout = "float" },
        tools = {
          debug = {
            cmd = { "bash", "-c", "env | sort | bat -l env" },
          },
        },
      },
    },
  },
  -- { "zbirenbaum/copilot.lua" },
  {
    "olimorris/codecompanion.nvim",
    enabled = false,
    cmd = { "CodeCompanion" },
    opts = {
      strategies = {
        chat = {
          adapter = "openai",
        },
        inline = {
          adapter = "openai",
        },
      },
    },
  },
  {
    "milanglacier/minuet-ai.nvim",
    enabled = false,
    event = "BufReadPre",
    opts = {
      provider = "codestral",
      notify = "debug",
      n_completions = 1,
      add_single_line_entry = false,
      virtualtext = {
        auto_trigger_ft = { "lua" },
        keymap = {
          accept = "<Tab>",
          accept_line = "<A-a>",
          accept_n_lines = "<A-z>",
          prev = "<A-[>",
          next = "<A-]>",
          dismiss = "<A-e>",
        },
      },
      provider_options = {
        codestral = {
          optional = {
            max_tokens = 256,
            stop = { "\n\n" },
          },
        },
        gemini = {
          optional = {
            generationConfig = {
              maxOutputTokens = 256,
            },
            safetySettings = {
              {
                category = "HARM_CATEGORY_DANGEROUS_CONTENT",
                threshold = "BLOCK_NONE",
              },
            },
          },
        },
      },
    },
  },
}
