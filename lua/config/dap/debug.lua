-- Single nvim-dap spec. lazy.nvim lets only ONE `config` win per plugin,
-- so all debugger setup lives here. Don't add nvim-dap specs elsewhere.
return {
  'mfussenegger/nvim-dap',
  dependencies = {
    'rcarriga/nvim-dap-ui',
    'nvim-neotest/nvim-nio',
    'mason-org/mason.nvim',
    'jay-babu/mason-nvim-dap.nvim',
    'leoluz/nvim-dap-go',
  },
  keys = {
    { '<F5>', function() require('dap').continue() end, desc = 'Debug: Start/Continue' },
    { '<F1>', function() require('dap').step_into() end, desc = 'Debug: Step Into' },
    { '<F2>', function() require('dap').step_over() end, desc = 'Debug: Step Over' },
    { '<F3>', function() require('dap').step_out() end, desc = 'Debug: Step Out' },
    { '<F7>', function() require('dapui').toggle() end, desc = 'Debug: Toggle UI' },
    { '<leader>b', function() require('dap').toggle_breakpoint() end, desc = 'Debug: Toggle Breakpoint' },
    { '<leader>B', function() require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, desc = 'Debug: Conditional Breakpoint' },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    -- Mason installs the adapters; they're wired up manually below
    require('mason-nvim-dap').setup {
      automatic_installation = true,
      ensure_installed = { 'delve', 'codelldb', 'js' },
    }

    -- UI (plain unicode icons, no Nerd Font needed)
    dapui.setup {
      icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
      controls = {
        icons = {
          pause = '⏸', play = '▶', step_into = '⏎', step_over = '⏭', step_out = '⏮',
          step_back = 'b', run_last = '▶▶', terminate = '⏹', disconnect = '⏏',
        },
      },
    }
    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close

    -- Breakpoint signs (Tokyo Night colors)
    vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#f7768e' })
    vim.api.nvim_set_hl(0, 'DapStop', { fg = '#e0af68' })
    local signs = { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '▶' }
    for name, icon in pairs(signs) do
      local hl = (name == 'Stopped') and 'DapStop' or 'DapBreak'
      vim.fn.sign_define('Dap' .. name, { text = icon, texthl = hl, numhl = hl })
    end

    -- Go (delve)
    require('dap-go').setup { delve = { detached = vim.fn.has 'win32' == 0 } }

    -- JavaScript / TypeScript (js-debug-adapter)
    dap.adapters['pwa-node'] = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = { command = 'js-debug-adapter', args = { '${port}' } },
    }
    dap.configurations.javascript = {
      {
        type = 'pwa-node',
        request = 'launch',
        name = 'Launch current file',
        program = '${file}',
        cwd = '${workspaceFolder}',
        sourceMaps = true,
      },
    }
    dap.configurations.typescript = dap.configurations.javascript

    -- Rust / C / C++ (codelldb)
    dap.adapters.codelldb = {
      type = 'server',
      port = '${port}',
      executable = { command = 'codelldb', args = { '--port', '${port}' } },
    }
    dap.configurations.rust = {
      {
        type = 'codelldb',
        request = 'launch',
        name = 'Launch executable',
        program = function()
          return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/target/debug/', 'file')
        end,
        cwd = '${workspaceFolder}',
        stopOnEntry = false,
      },
    }
    dap.configurations.c = dap.configurations.rust
    dap.configurations.cpp = dap.configurations.rust
  end,
}
