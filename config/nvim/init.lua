--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
--  This gets kinda fucky when recording macros
-- vim.keymap.set('n', '<Space>', '<Nop>', { silent = true })
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '


-- Swap ` and ' 
-- This breaks which-key
-- vim.keymap.set({'n', 'v'}, "'", "`", {noremap = true,})
-- vim.keymap.set({'n', 'v'}, "`", "'", {noremap = true,})
-- I can only have one of these or it becomes a circular mapping for some reason.  I can deal with just jumping to the position.  
-- If I want the mark at the beginning, I'll put it at the beginning
vim.keymap.set('n', "'", '<Cmd>lua require("which-key").show("`", { mode = "n" })<CR>', {noremap = true, silent = true })
-- vim.keymap.set('n', "`", '<Cmd>lua require("which-key").show("\'", { mode = "n" })<CR>', {noremap = true, silent = true })

-- Make word wrap easier
vim.keymap.set({'n', 'v'}, 'j', 'gj', {noremap = true,})
vim.keymap.set({'n', 'v'}, 'k', 'gk', {noremap = true,}) 
vim.cmd(":set whichwrap+=lh")

vim.o.virtualedit="block"

-- IDK if I need these now that I have flash, but this makes it easier to tell when I have caps lock on 
vim.keymap.set({'n', 'v'}, 'J', '5j', {noremap = true})
vim.keymap.set({'n', 'v'}, 'K', '5k', {noremap = true}) 

vim.keymap.set({'n', 'v'}, 's', '<nop>', {noremap = true}) 
vim.keymap.set({'n', 'v'}, 'S', '<nop>', {noremap = true}) 

vim.keymap.set({'n', 'v'}, 'gj', ':join<CR>', {noremap = true, desc = 'Join'})
vim.keymap.set('n', 'gJ', 'k:join<CR>', {noremap = true, desc = 'Join with above'})
vim.keymap.set({'n'}, 'gk', function()vim.lsp.buf.hover() end, {noremap = true, desc = 'LSP hover'}) 

--- Get rid of overtype mode, replace it with 'delete one character and insert'
vim.keymap.set('n', 'R', '"_cl')
-- Insert a newline with leader enter.  Had to add leader because I needed enter to follow links or something?  Maybe I could re-add it but disable it in help files?

-- x uses the black hole register (normal and visual)
vim.keymap.set({'n', 'v'}, 'x', '"_x')
vim.keymap.set({'n', 'v'}, 'X', '"_X')
-- Do the same with c (normal and visual)
vim.keymap.set({'n', 'v'}, 'c', '"_c')
vim.keymap.set('n', 'C', '"_C')
-- D can keep saving cuts - leave it as default

-- don't overwrite the unnamed register when pasting in visual mode
vim.keymap.set('v', 'p', 'P')

vim.keymap.set('n', '<leader>D', "v^d", { desc = 'Delete to beginning of line'})

vim.o.background = "dark" -- or "light" for light mode

vim.opt.foldmethod = "indent"

-- Regular Ctrl V paste from the register?  Do I want this?  Is there something else I should make it?  I thought <C-p>, but that's previous
vim.keymap.set({'i', 'c'}, '<C-v>', '<C-r>"')

-- ABC TODO Unjoin?  Example: :%s/,/,\r/g splits a line at every comma.  Visual mode also.  Maybe I can just git gud at search and remember that, it's not complicated

-- Restore old Q functionality
vim.keymap.set('n', 'Q', function()
  local reg = vim.fn.reg_recorded()
  return reg == '' and '' or ('@' .. reg)
end, { expr = true })

-- Add multicursor to <leader>q
vim.keymap.set('n', '<leader>q', 'Q', {noremap = true, desc = 'Toggle Multicursor'})

-- Ctrl L doesn't go through SSH I guess, so have to add a mapping to clear multicursors
local function multicursors_clear_all()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end
vim.keymap.set('n', '<leader>Q', multicursors_clear_all, { desc = 'Clear all multicursors' })


-- This was causing issue where it would take 10s to to the treesitter and give up
-- vim.api.nvim_create_autocmd({ "FileType"}, {  -- this seems to only work after treesitter is loaded.  ie must switch buffer and switch back
--     callback = function()
--
--         -- check if treesitter has parser 
--         if require("nvim-treesitter.parsers").has_parser() then
--
--             -- use treesitter folding
--             vim.opt.foldmethod = "expr"
--             vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
--         else
--
--             -- use alternative foldmethod
--             vim.opt.foldmethod = "indent"
--         end
--     end,
-- }) 

vim.o.foldlevel = 9
-- vim.opt.foldtext = "" -- abc todo this could be improved.  Triangle instead of + if I can figure out how to change that 
vim.o.foldcolumn = '1'
vim.o.foldlevelstart = 99
-- vim.wo.foldtext = '' -- abc todo what's wo instead of o or opt?  Seems to do the same thing.  I think there's a local variant vs global?  :help vim.wo
vim.opt.fillchars = {
  fold = ' ', -- /
  foldclose = "",--'',
  foldopen = "",--'',
  foldsep = ' ',
  foldinner = ' ',
  stl = ' ', -- active window status line
  stlnc = ' ' -- nonactive window status line
}

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.o`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.o.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
-- vim.o.relativenumber = true
vim.keymap.set('n', '<leader>zl', ':set invrelativenumber<cr>', { desc = 'toggle relative line numbers'})

-- Enable mouse mode, can be useful for resizing splits for example!
-- vim.o.mouse = 'a'
-- ABC TODO use a function to just do zm to toggle
vim.o.mouse = ''
vim.keymap.set('n', '<leader>zmn', ':set mouse=<cr>', { desc = 'mouse off'})
vim.keymap.set('n', '<leader>zma', ':set mouse=a<cr>', { desc = 'mouse on'})

vim.keymap.set('n', '<leader>zw', ':set invwrap<cr>', { desc = 'toggle line wrap'})
vim.o.linebreak = true

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Sync clipboard between OS and Neovim.
-- Need this extra function over SSH - wezterm and windows term won't let remote scripts access the local clipboard
function my_paste(reg)
    return function(lines)
        local content = vim.fn.getreg('"')
        local mode = vim.api.nvim_get_mode().mode
        if (mode == "\22") then -- this is whether I'm in visual block when I paste not whether I was when I copied.  ABC TODO is there a way I can do that?
          return content  -- This prints an angry message, but it's fine
        else
          return vim.split(content, '\n')
        end
    end
end

if (os.getenv('SSH_TTY') == nil)
then
    vim.o.clipboard = 'unnamedplus'
else
    vim.o.clipboard = 'unnamedplus'
    vim.g.clipboard = {
      name = 'OSC 52',
      copy = {
        ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
        ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
      },
      paste = {
        ["+"] = my_paste("+"),
        ["*"] = my_paste("*"),
    },
}
end
-- ABC TODO maybe I can use the leader key to determine if I want to save to the system clipboard or not


-- Enable autoread to watch for file changes
vim.o.autoread = true

-- Create an autocommand to trigger checktime, which refreshes buffers
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  callback = function()
    if vim.o.buftype ~= "nofile" then
      vim.cmd("checktime")
    end
  end,
})

-- ABC TODO audit these "silent"s in all my mappings
vim.keymap.set('n', '<leader>p', 'viwP', {noremap = true, silent = true, desc = '[P]aste over word'})
vim.keymap.set('n', '<leader>P', 'v$hP', {noremap = true, silent = true, desc = '[P]aste over remainder of line'})
vim.keymap.set('n', '<leader>r', ':s/<C-r><C-w>/<C-r>"/<CR>n', {noremap = true, silent = true, desc = '[R]eplace word with clipboard + next'})
vim.keymap.set('n', '<leader>Rp', ':.,$s/<C-r><C-w>/<C-r>"/gc<CR>', {noremap = true, silent = true, desc = '[R]eplace current word with [p]aste'})
vim.keymap.set('n', '<leader>Rt', ':.,$s/<C-r><C-w>//gc<Left><Left><Left>', {noremap = true, silent = true, desc = '[R]eplace current word with [t]ext'})

vim.keymap.set('v', '<leader>r', '"zy:s/<C-r>z/<C-r>"/<CR>n', {noremap = true, silent = true, desc = '[R]eplace selection with clipboard + next'})
vim.keymap.set('v', '<leader>Rp', '"zy:.,$s/<C-r>z/<C-r>"/gc<CR>', {noremap = true, silent = true, desc = '[R]eplace selection with [p]aste'})
vim.keymap.set('v', '<leader>Rt', '"zy:.,$s/<C-r>z//gc<Left><Left><Left>', {noremap = true, silent = true, desc = '[R]eplace selection with [t]ext'})


vim.keymap.set('n', '<leader>y', 'yiw', {noremap = true, silent = true, desc = '[Y]ank word'})
vim.keymap.set('n', '<leader>d', 'diw', {noremap = true, silent = true, desc = '[D]elete word'})
vim.keymap.set('n', '<leader>c', '"_ciw', {desc = '[C]hange word'})
vim.keymap.set('n', '<leader>v', 'viw', {desc = '[V]isual select word'})
vim.keymap.set('n', '<leader>D', 'v^d', {desc = '[D]elete before cursor'})
vim.keymap.set('n', '<leader>Y', 'v^y', {noremap = true, silent = true, desc = '[Y]ank before cursor'})
vim.keymap.set('n', '<leader>C', 'v^"_c', {desc = '[C]hange before cursor'})

--  ABC TODO Fix gc and gcc.  I'll always want the whole line in normal mode.  Maybe increasing the timeout is enough
--  Maybe set gcc in visual mode to do it also?  will that work?  probably not, recursive?  noremap?
-- vim.keymap.set('n', 'g/', 'gcc', {noremap = true, silent = true})
--
vim.keymap.set({'n', 'v'}, 'gh', '^', {noremap = true, silent = true, desc = 'Beginning of line'})
vim.keymap.set({'n', 'v'}, 'gl', '$', {noremap = true, silent = true, desc = 'End of line'})

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.o.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
-- ABC TODO is this fine?  Looks like it might be breaking which-key for <leader> on startup until I press a different key (like v)
vim.o.timeout = false
-- vim.o.timeoutlen = 750

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.o.list = true
vim.opt.listchars = { tab = '» ', space = '·', nbsp = '␣' }
-- Don't really need this one anymore either, now that I've synced the system clipboard.  Maybe keep it just for compatibility
vim.keymap.set('n', '<leader>zh', ':set invlist<cr>', { desc = 'toggle whitespace chars'})
vim.keymap.set('n', '+', ':res +1<cr>' )
vim.keymap.set('n', '-', ':res -1<cr>' )

-- Preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- Show which line your cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 5

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.o.confirm = true

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps  
-- ABC TODO would I ever use this?
-- vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<C-w>t', ':tab split<cr>', { desc = 'Split buffer to new tab' }) -- Should this be capital since I can't seem to remove the existing capital map?
vim.keymap.set('n', '<C-w>n', ':$tabnew<cr>', { desc = 'New tab' })

-- Cycle through tabs
-- Remap these to Ctrl ., through wezterm
vim.keymap.set('n', '<F3>', ':tabn<cr>', { desc = 'Next tab' })
vim.keymap.set('n', '<F2>', ':tabN<cr>', { desc = 'Prev tab' })
-- vim.keymap.set('n', 'H', ':tabN<cr>', { desc = 'Prev tab' })
-- vim.keymap.set('n', 'L', ':tabn<cr>', { desc = 'Next tab' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)



-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  'NMAC427/guess-indent.nvim', -- Detect tabstop and shiftwidth automatically
  {
    'sindrets/diffview.nvim',
    config = function()
      require('diffview').setup({
        keymaps = {
          view = {
          -- [ "<leader>e"] = "<Cmd>DiffviewToggleFiles<CR>",
          { "n", "<leader>e", require("diffview.config").actions.toggle_files, { desc = "Toggle file pane" }},
          { "n", "<leader>b", false},
          },
          file_panel = {
          -- [ "<leader>e"] = "<Cmd>DiffviewToggleFiles<CR>",
          { "n", "<leader>e", require("diffview.config").actions.toggle_files, { desc = "Toggle file pane" }},
          { "n", "<leader>b", false},
          },
        },
        -- hooks = {  -- ABC TODO can't get this one to work
        --   view_opened = function(view)
        --     local actions = require("diffview.actions")
        --     actions.close_all_folds()
        --   end,
        -- },
      })
    end
  },
  {
    'nat-418/boole.nvim',
    config = function()
      require('boole').setup({
        mappings = {
          increment = '<C-a>',
          decrement = '<C-x>'
        },
        -- User defined loops
        -- additions = {
        --   -- ABC TODO this seemed to only somewhat work?  Seems like it should be enabled by default
        --   {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'},
        -- },
        -- allow_caps_additions = {
        --   {'enable', 'disable'}
        --   -- enable → disable
        --   -- Enable → Disable
        --   -- ENABLE → DISABLE
        -- }
      })
    end
  },
  -- NOTE: Plugins can also be added by using a table,
  -- with the first argument being the link and the following
  -- keys can be used to configure plugin behavior/loading/etc.
  --
  -- Use `opts = {}` to automatically pass options to a plugin's `setup()` function, forcing the plugin to be loaded.
  --

  -- Alternatively, use `config = function() ... end` for full control over the configuration.
  -- If you prefer to call `setup` explicitly, use:
  --    {
  --        'lewis6991/gitsigns.nvim',
  --        config = function()
  --            require('gitsigns').setup({
  --                -- Your gitsigns configuration here
  --            })
  --        end,
  --    }
  --
  -- Here is a more advanced example where we pass configuration
  -- options to `gitsigns.nvim`.
  --
  -- See `:help gitsigns` to understand what the configuration keys do
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
      current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns

        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
        end

        -- stylua: ignore start
        map("n", "]h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gs.nav_hunk("next")
          end
        end, "Next Hunk")
        map("n", "[h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gs.nav_hunk("prev")
          end
        end, "Prev Hunk")
        map("n", "<leader>gN", function() gs.nav_hunk("prev") end, "Prev Hunk")
        map("n", "<leader>gn", function() gs.nav_hunk("next") end, "Next Hunk")
        map({ "n", "x" }, "<leader>gs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
        map({ "n", "x" }, "<leader>gr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
        map("n", "<leader>gu", gs.undo_stage_hunk, "Undo Stage Hunk")
        map("n", "<leader>gp", gs.preview_hunk_inline, "Preview Hunk Inline")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame Line")
        map("n", "<leader>gd", gs.diffthis, "Diff This")
        map("n", "<leader>gD", function() gs.diffthis("~") end, "Diff This ~")
      end,
    },
  },
  {
    "radyz/telescope-gitsigns",
    dependencies = {
      "lewis6991/gitsigns.nvim",
      "nvim-telescope/telescope.nvim",
    }
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    config = function()
      require('neo-tree').setup {
        window = {
          mappings = {
          ["<space>"] = "none",
          ["/"] = "none",
          },
        },
      }
    end,
    lazy = false, -- neo-tree will lazily load itself
  },
  {
    'fei6409/log-highlight.nvim',
    config = function()
        require('log-highlight').setup {}
    end,
  },
  
  { "ellisonleao/gruvbox.nvim", priority = 1000 , config = true, 
      opts = {
        italic = {
        strings = false,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
      },
    }
  },
  { "Mofiqul/dracula.nvim", priority = 1000 , config = true, opts = {italic_comment = true}},
  { "nyoom-engineering/oxocarbon.nvim", priority = 1000, build = false,},
  { "scottmckendry/cyberdream.nvim", priority = 1000 ,
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    opts = {
        italic_comments = true,
      },

  },
  -- { "chaoren/vim-wordmotion" },  -- I'm not sure if this is more headache than it's worth

  -- NOTE: Plugins can also be configured to run Lua code when they are loaded.
  --
  -- This is often very useful to both group configuration, as well as handle
  -- lazy loading plugins that don't need to be loaded immediately at startup.
  --
  -- For example, in the following configuration, we use:
  --  event = 'VimEnter'
  --
  -- which loads which-key before all the UI elements are loaded. Events can be
  -- normal autocommands events (`:help autocmd-events`).
  --
  -- Then, because we use the `opts` key (recommended), the configuration runs
  -- after the plugin has been loaded as `require(MODULE).setup(opts)`.

  -- {"OXY2DEV/markview.nvim", -- ABC TODO This didn't super work, also seemed to be more trouble than it's worth.  Maybe the right move is just to make mkdnflow active on a custom format.  Or mabye put everything in code blocks.  That's stupid for at least some of this.  What problem was I trying to solve here again?  Using my notes as they are and also having good markdown rendering if I ever make more formalized notes?  That seems unlikely.  I got it mostly working though
  --   lazy = false,
  --     config = function()
  --     require('markview').setup({
  --
  --     markdown_inline = {
  --         enable = nil,
  --       checkboxes = { enable = false, },
  --       hyperlinks = { enable = false, }
  --     },
  --     })
  --   end
  -- },
  {
    'jakewvincent/mkdnflow.nvim',
    ft = { 'markdown', 'rmd', 'md', 'note' },  -- Add custom filetypes here if configured
    config = function()
      require('mkdnflow').setup({
        filetypes = {
          markdown = true,
          rmd = true,
          note = true,
        },
        modules = {
          bib = false,
          buffers = true,
          conceal = false,
          cursor = false,
          folds = false,
          foldtext = false,
          links = false,
          lists = true,
          maps = true,  -- keymaps.  so need this to do the todos
          paths = false,
          tables = true,
          templates = false,
          to_do = true,
          yaml = false,
          completion = false,
        },
        mappings = {
          MkdnFoldSection = false,
          MkdnUnfoldSection = false,
          MkdnEnter = {'i', '<CR>'},
          MkdnUpdateNumbering = {'n', '<leader>n'},
          MkdnTableNewRowBelow = { 'n', '<leader>tir' },
          MkdnTableNewRowAbove = { 'n', '<leader>tiR' },
          MkdnTableNewColAfter = { 'n', '<leader>tic' },
          MkdnTableNewColBefore = { 'n', '<leader>tiC' },
          MkdnTableDeleteRow = { 'n', '<leader>tdr' },
          MkdnTableDeleteCol = { 'n', '<leader>tdc' },
          MkdnTableAlignLeft = { 'n', '<leader>tal' },
          MkdnTableAlignRight = { 'n', '<leader>tar' },
          MkdnTableAlignCenter = { 'n', '<leader>tac' },
          MkdnTableAlignDefault = { 'n', '<leader>tax' },
        },
        to_do = {
          highlight = true,
          statuses = {
              not_started = { marker = ' ',
                highlight = {
                  -- marker = {fg = "#fc6060", link = ''},
                  marker = {link = ''},
                  content = { link = ''}
                  }},
              in_progress = { marker = '-',
                highlight = {
                  marker = { fg = "#ff9021", bold = false, link = ''},
                  content = { link = '', bold = false}
                  }},
              next = {
                marker = 'o',
                highlight = {
                  marker = { fg =  "#0390fc" ,bold = false, link = ''},
                  content = { link = ''}
                  }},
              complete = { marker = { 'X', 'x' } ,
                highlight = {
                  -- marker = {fg = "#32a84c",link = ''},
                  marker = {link = ''},
                  content = {link = ''}
                  }},
            urgent = { marker = '!' ,
                highlight = {
                  marker = { fg =  "#F34040" ,bold = true, link = ''},
                  content = {link = '', bold = true}
                  }},
            maybe = { marker = '0',  -- why does question mark not work?
                highlight = {
                  marker = { fg =  "#FFF236" ,bold = true, link = ''},
                  content = {link = ''}
                  }},
          },
          status_order = { 'not_started', 'next', 'in_progress', 'complete' },
          status_propagation = { up = false, down = false },
        },
      })
        -- ABC TODO NOW Sometimes these don't show up and what's up with that?  Seems to depend on whether it's the first file I open, prob something with lazy loading.  Highlights above are flakey in the same way.  Table works, but list doesn't hmmm
        vim.keymap.set('n', '<leader>tn', ':MkdnTable ', {buf=0, desc = 'New table [rows] [columns] (no headers (optional))'})
        vim.keymap.set('n', '<leader>tf', ':MkdnTableFormat<CR> ', {buf=0, desc = 'Format Table'})
        vim.keymap.set({'n', 'v'}, '<leader>l', ':MkdnChangeListType ul<CR> ', {buf=0, desc = 'Make todo list into regular list'})
        -- ABC TODO NOW  disabled until I fix the surround plugins
        -- vim.keymap.set('n', '<leader>fb', 'gsaiw_.', {buf=0, remap=true, desc = 'Bold word'})
        -- vim.keymap.set('n', '<leader>fi', 'gsaiw_', {buf=0, remap=true, desc = 'Italicize word'})
        -- vim.keymap.set('n', '<leader>fu', 'gsd_', {buf=0, remap=true, desc = 'Unformat'})
        -- vim.keymap.set('v', '<leader>fb', 'gsa_gvlolsa_', {buf=0, remap=true, desc = 'Bold selection'})
        -- vim.keymap.set('v', '<leader>fi', 'gsa_', {buf=0, remap=true, desc = 'Italicize selection'})
      --
    end
  },
  { -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VeryLazy', -- Sets the loading event to 'VimEnter'
    opts = {
      -- delay between pressing a key and opening which-key (milliseconds)
      -- this setting is independent of vim.o.timeoutlen
      delay = 0,
      icons = {
        -- set icon mappings to true if you have a Nerd Font
        mappings = vim.g.have_nerd_font,
        -- If you are using a Nerd Font: set icons.keys to an empty table which will use the
        -- default which-key.nvim defined Nerd Font icons, otherwise define a string table
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-…> ',
          M = '<M-…> ',
          D = '<D-…> ',
          S = '<S-…> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          ScrollWheelDown = '<ScrollWheelDown> ',
          ScrollWheelUp = '<ScrollWheelUp> ',
          NL = '<NL> ',
          BS = '<BS> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
          F1 = '<F1>',
          F2 = '<F2>',
          F3 = '<F3>',
          F4 = '<F4>',
          F5 = '<F5>',
          F6 = '<F6>',
          F7 = '<F7>',
          F8 = '<F8>',
          F9 = '<F9>',
          F10 = '<F10>',
          F11 = '<F11>',
          F12 = '<F12>',
        },
      },

      -- Document existing key chains
      spec = {
        { 'gs', group = '[S]urround' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>t', group = '[T]able' },
        { '<leader>f', group = '[F]ormat', mode = { 'n', 'v' } },
        { '<leader>ti', group = '[I]nsert' },
        { '<leader>td', group = '[D]elete' },
        { '<leader>ta', group = '[A]lign' },
        { '<leader>z', group = 'Settings' },
        { '<leader>S', group = '[S]essions' },
        { '<leader>R', group = '[R]eplace', mode = { 'n', 'v' }},
        { "<leader>w",
            group = "[W]indows/Panes",
            proxy = "<c-w>",
            expand = function()
              return require("which-key.extras").expand.win()
            end,
          },
        { '<leader>g', group = '[G]it Hunk', mode = { 'n', 'v' } },
      },
    },
  },

  -- NOTE: Plugins can specify dependencies.
  --
  -- The dependencies are proper plugin specifications as well - anything
  -- you do for a plugin at the top level, you can do for a dependency.
  --
  -- Use the `dependencies` key to specify the dependencies of a particular plugin

  { -- Fuzzy Finder (files, lsp, etc)
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { -- If encountering errors, see telescope-fzf-native README for installation instructions
        'nvim-telescope/telescope-fzf-native.nvim',

        -- `build` is used to run some command when the plugin is installed/updated.
        -- This is only run then, not every time Neovim starts up.
        build = 'make',

        -- `cond` is a condition used to determine whether this plugin should be
        -- installed and loaded.
        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },

      -- Useful for getting pretty icons, but requires a Nerd Font.
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    config = function()
      -- Telescope is a fuzzy finder that comes with a lot of different things that
      -- it can fuzzy find! It's more than just a "file finder", it can search
      -- many different aspects of Neovim, your workspace, LSP, and more!
      --
      -- The easiest way to use Telescope, is to start by doing something like:
      --  :Telescope help_tags
      --
      -- After running this command, a window will open up and you're able to
      -- type in the prompt window. You'll see a list of `help_tags` options and
      -- a corresponding preview of the help.
      --
      -- Two important keymaps to use while in Telescope are:
      --  - Insert mode: <c-/>
      --  - Normal mode: ?
      --
      -- This opens a window that shows you all of the keymaps for the current
      -- Telescope picker. This is really useful to discover what Telescope can
      -- do as well as how to actually do it!

      -- [[ Configure Telescope ]]
      -- See `:help telescope` and `:help telescope.setup()`
      require('telescope').setup {
        -- You can put your default mappings / updates / etc. in here
        --  All the info you're looking for is in `:help telescope.setup()`

        defaults = {
          mappings = {
            i = { 
              ['<c-space>'] = 'to_fuzzy_refine',
              ["<C-j>"] = require('telescope.actions').preview_scrolling_down,
              ["<C-k>"] = require('telescope.actions').preview_scrolling_up,
              ["<C-l>"] = function(prompt_bufnr)
                require('telescope.actions').results_scrolling_right(prompt_bufnr)
                require('telescope.actions').preview_scrolling_right(prompt_bufnr)
                end,
              ["<C-h>"] = function(prompt_bufnr)
                require('telescope.actions').results_scrolling_left(prompt_bufnr)
                require('telescope.actions').preview_scrolling_left(prompt_bufnr)
                end,
              ["<C-i>"] = require('telescope.actions').cycle_history_next,
              ["<C-o>"] = require('telescope.actions').cycle_history_prev,
              ["<C-?>"] = "which_key",
            },
            n = {
              ["<C-?>"] = "which_key",
              -- These just scroll the buffer, not actually move the cursor, but that's better than nothing
              -- Actually no, I'd rather scroll the preview
              -- ["<C-d>"] = function(prompt_bufnr)
              --   require('telescope.actions').results_scrolling_down(prompt_bufnr)
              --   end,
              -- ["<C-u>"] = function(prompt_bufnr)
              --   require('telescope.actions').results_scrolling_up(prompt_bufnr)
              --   end,
              ["<C-l>"] = function(prompt_bufnr)
                require('telescope.actions').results_scrolling_right(prompt_bufnr)
                require('telescope.actions').preview_scrolling_right(prompt_bufnr)
                end,
              ["<C-h>"] = function(prompt_bufnr)
                require('telescope.actions').results_scrolling_left(prompt_bufnr)
                require('telescope.actions').preview_scrolling_left(prompt_bufnr)
                end,
            }
          },
          layout_config = {
            prompt_position = 'top',
          },
          sorting_strategy = 'ascending',
        },
        -- pickers = {}
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
        },
      }

      -- Enable Telescope extensions if they are installed
      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')
      pcall(require('telescope').load_extension, 'git_signs')

      -- See `:help telescope.builtin`
      local builtin = require 'telescope.builtin'
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', function() builtin.find_files{path_display = { "filename_first" }, hidden=true, follow=true} end, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', function()builtin.grep_string{path_display = { "filename_first" }} end, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', function()builtin.live_grep{path_display = { "filename_first" }} end, { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader>sj', builtin.jumplist, { desc = '[S]earch [J]umplist' })
      vim.keymap.set('n', '<leader>sm', builtin.marks, { desc = '[S]earch [M]arks' })
      vim.keymap.set('n', '<leader><leader>', function()builtin.buffers{path_display = { "filename_first" }} end, { desc = '[ ] Find existing buffers' })
      -- builtin.search_history doesn't seem useful - it's just in the current buffer, doesn't put it into telescope

      -- Slightly advanced example of overriding default behavior and theme -- Disabled this, just use the default
      -- vim.keymap.set('n', '<leader>/', function()
      --   -- You can pass additional configuration to Telescope to change the theme, layout, etc.
      --   builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
      --     winblend = 10,
      --     previewer = false,
      --   })
      -- end, { desc = '[/] Fuzzily search in current buffer' })
      vim.keymap.set('n', '<leader>/', builtin.current_buffer_fuzzy_find, { desc = '[/] Fuzzily search in current buffer' })

      -- It's also possible to pass additional configuration options.
      --  See `:help telescope.builtin.live_grep()` for information about particular keys
      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep {
          grep_open_files = true,
          prompt_title = 'Live Grep in Open Files',
        }
      end, { desc = '[S]earch [/] in Open Files' })


      -- ABC TODO maybe make the above fuzzy search open files, this fuzzy search any file, and <leader>saz fuzzy search all all files
      vim.keymap.set('n', '<leader>sz', function() builtin.grep_string{path_display = { "filename_first" }, grep_open_files = true,  search = '' } end, { desc = 'Fu[z]zy [S]earch in Open Files' })

      --  ABC TODO NOW lazyvim has a hotkey to toggle searching hidden/ignored files, do I want that??
      vim.keymap.set('n', '<leader>saa', function() builtin.find_files{path_display = { "filename_first" }, no_ignore=true, hidden=true, follow=true} end, { desc = '[S]earch [A]ll [A]ll Files (with symlinks)' })
      vim.keymap.set('n', '<leader>saf', function() builtin.find_files{path_display = { "filename_first" }, no_ignore=true, hidden=true} end, { desc = '[S]earch [A]ll [F]iles' })
      vim.keymap.set('n', '<leader>sag', function() builtin.live_grep{path_display = { "filename_first" },  vimgrep_arguments = { 'rg', '--color=never', '--no-heading', '--with-filename', '--line-number', '--column', '--smart-case', '-uu' }} end, { desc = '[S]earch [A]ll [G]rep' })
      vim.keymap.set('n', '<leader>saw', function() builtin.grep_string{path_display = { "filename_first" },  vimgrep_arguments = { 'rg', '--color=never', '--no-heading', '--with-filename', '--line-number', '--column', '--smart-case', '-uu' }} end, { desc = '[S]earch [A]ll [W]ord' })

      -- The main project tree is too big for this, but it seems to work in my notes folder
      vim.keymap.set('n', '<leader>saz', function() builtin.grep_string{path_display = { "filename_first" },  search = '' } end, { desc = 'Fu[z]zy [S]earch [A]ll files (except hidden/ingored)' })

    end,
  },

  -- LSP Plugins
  {
    -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
    -- used for completion, annotations and signatures of Neovim apis
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },
  {
    -- Main LSP Configuration
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      -- Mason must be loaded before its dependents so we need to set it up here.
      -- NOTE: `opts = {}` is the same as calling `require('mason').setup({})`
      { 'mason-org/mason.nvim', opts = {}}, -- It's one of these that causes the glibc lua error
      {'mason-org/mason-lspconfig.nvim'}, -- It's one of these that causes the glibc lua error
      'WhoIsSethDaniel/mason-tool-installer.nvim',

      -- Useful status updates for LSP.
      { 'j-hui/fidget.nvim', opts = {} },

      -- Allows extra capabilities provided by blink.cmp
      'saghen/blink.cmp',
    },
    config = function()
      -- Brief aside: **What is LSP?**
      --
      -- LSP is an initialism you've probably heard, but might not understand what it is.
      --
      -- LSP stands for Language Server Protocol. It's a protocol that helps editors
      -- and language tooling communicate in a standardized fashion.
      --
      -- In general, you have a "server" which is some tool built to understand a particular
      -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
      -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
      -- processes that communicate with some "client" - in this case, Neovim!
      --
      -- LSP provides Neovim with features like:
      --  - Go to definition
      --  - Find references
      --  - Autocompletion
      --  - Symbol Search
      --  - and more!
      --
      -- Thus, Language Servers are external tools that must be installed separately from
      -- Neovim. This is where `mason` and related plugins come into play.
      --
      -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
      -- and elegantly composed help section, `:help lsp-vs-treesitter`

      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
        callback = function(event)
          -- NOTE: Remember that Lua is a real programming language, and as such it is possible
          -- to define small helper and utility functions so you don't have to repeat yourself.
          --
          -- In this case, we create a function that lets us more easily define mappings specific
          -- for LSP related items. It sets the mode, buffer and description for us each time.
          local map = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          -- Rename the variable under your cursor.
          --  Most Language Servers support renaming across files, etc.
          map('grn', vim.lsp.buf.rename, '[R]e[n]ame')

          -- Execute a code action, usually your cursor needs to be on top of an error
          -- or a suggestion from your LSP for this to activate.
          map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

          -- Find references for the word under your cursor.
          map('grr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')

          -- Jump to the implementation of the word under your cursor.
          --  Useful when your language has ways of declaring types without an actual implementation.
          map('gri', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')

          -- Jump to the definition of the word under your cursor.
          --  This is where a variable was first declared, or where a function is defined, etc.
          --  To jump back, press <C-t>.
          map('grd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')

          -- WARN: This is not Goto Definition, this is Goto Declaration.
          --  For example, in C this would take you to the header.
          map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

          -- Fuzzy find all the symbols in your current document.
          --  Symbols are things like variables, functions, types, etc.
          map('gO', function() require('telescope.builtin').lsp_document_symbols{symbol_width = 60} end, 'Open Document Symbols')

          -- Fuzzy find all the symbols in your current workspace.
          --  Similar to document symbols, except searches over your entire project.
          map('gW', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Open Workspace Symbols')

          -- Jump to the type of the word under your cursor.
          --  Useful when you're not sure what type a variable is and you want to see
          --  the definition of its *type*, not where it was *defined*.
          map('grt', require('telescope.builtin').lsp_type_definitions, '[G]oto [T]ype Definition')

          map('grh', "<cmd>LspClangdSwitchSourceHeader<cr>", '[G]oto [H]eader / Source')

          -- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
          ---@param client vim.lsp.Client
          ---@param method vim.lsp.protocol.Method
          ---@param bufnr? integer some lsp support methods only in specific files
          ---@return boolean
          local function client_supports_method(client, method, bufnr)
            if vim.fn.has 'nvim-0.11' == 1 then
              return client:supports_method(method, bufnr)
            else
              return client.supports_method(method, { bufnr = bufnr })
            end
          end

          -- The following two autocommands are used to highlight references of the
          -- word under your cursor when your cursor rests there for a little while.
          --    See `:help CursorHold` for information about when this is executed
          --
          -- When you move your cursor, the highlights will be cleared (the second autocommand).
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
              end,
            })
          end

          -- The following code creates a keymap to toggle inlay hints in your
          -- code, if the language server you are using supports them
          --
          -- This may be unwanted, since they displace some of your code
          -- if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
          --   map('<leader>th', function()
          --     vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
          --   end, '[T]oggle Inlay [H]ints')
          -- end
        end,
      })

      -- Diagnostic Config
      -- See :help vim.diagnostic.Opts
      vim.diagnostic.config {
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = '󰅚 ',
            [vim.diagnostic.severity.WARN] = '󰀪 ',
            [vim.diagnostic.severity.INFO] = '󰋽 ',
            [vim.diagnostic.severity.HINT] = '󰌶 ',
          },
        } or {},
        virtual_text = {
          source = 'if_many',
          spacing = 2,
          format = function(diagnostic)
            local diagnostic_message = {
              [vim.diagnostic.severity.ERROR] = diagnostic.message,
              [vim.diagnostic.severity.WARN] = diagnostic.message,
              [vim.diagnostic.severity.INFO] = diagnostic.message,
              [vim.diagnostic.severity.HINT] = diagnostic.message,
            }
            return diagnostic_message[diagnostic.severity]
          end,
        },
      }

      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add blink.cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with blink.cmp, and then broadcast that to the servers.
      local capabilities = require('blink.cmp').get_lsp_capabilities()

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      local servers = {
        clangd = {
          cmd = {"clangd", -- Looks for compile_commands.json in the root folder - just symlink it to there
            -- "--clang-tidy=false",
            "--header-insertion=never"
          },
        },
        -- gopls = {},
        -- pyright = {},
        -- rust_analyzer = {},
        -- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
        --
        -- Some languages (like typescript) have entire language plugins that can be useful:
        --    https://github.com/pmizio/typescript-tools.nvim
        --
        -- But for many setups, the LSP (`ts_ls`) will work just fine
        -- ts_ls = {},
        --

        lua_ls = {
          -- cmd = { ... },
          -- filetypes = { ... },
          -- capabilities = {},
          settings = {
            Lua = {
              completion = {
                callSnippet = 'Replace',
              },
              -- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
              -- diagnostics = { disable = { 'missing-fields' } },
            },
          },
        },
      }

      -- Ensure the servers and tools above are installed
      --
      -- To check the current status of installed tools and/or manually install
      -- other tools, you can run
      --    :Mason
      --
      -- You can press `g?` for help in this menu.
      --
      -- `mason` had to be setup earlier: to configure its options see the
      -- `dependencies` table for `nvim-lspconfig` above.
      --
      -- You can add other tools here that you want Mason to install
      -- for you, so that they are available from within Neovim.
      local ensure_installed = vim.tbl_keys(servers or {})
      vim.list_extend(ensure_installed, {
        'stylua', -- Used to format Lua code
        'basedpyright',
      })
      require('mason-tool-installer').setup { ensure_installed = ensure_installed }

      require('mason-lspconfig').setup {
        ensure_installed = {}, -- explicitly set to an empty table (Kickstart populates installs via mason-tool-installer)
        automatic_installation = false,
        handlers = {
          function(server_name)
            local server = servers[server_name] or {}
            -- This handles overriding only values explicitly passed
            -- by the server configuration above. Useful when disabling
            -- certain features of an LSP (for example, turning off formatting for ts_ls)
            server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
            require('lspconfig')[server_name].setup(server)
          end,
        },
      }
    end,
  },

  { -- Autoformat
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    -- keys = {
    --   {
    --     '<leader>f',
    --     function()
    --       require('conform').format { async = true, lsp_format = 'fallback' }
    --     end,
    --     mode = '',
    --     desc = '[F]ormat buffer',
    --   },
    -- },
    opts = {
      notify_on_error = false,
      -- format_on_save = function(bufnr)
      --   -- Disable "format_on_save lsp_fallback" for languages that don't
      --   -- have a well standardized coding style. You can add additional
      --   -- languages here or re-enable it for the disabled ones.
      --   local disable_filetypes = { c = true, cpp = true }
      --   if disable_filetypes[vim.bo[bufnr].filetype] then
      --     return nil
      --   else
      --     return {
      --       timeout_ms = 500,
      --       lsp_format = 'fallback',
      --     }
      --   end
      -- end,
      formatters_by_ft = {
        lua = { 'stylua' },
        python = { 'basedpyright' },
        -- Conform can also run multiple formatters sequentially
        -- python = { "isort", "black" },
        --
        -- You can use 'stop_after_first' to run the first available formatter from the list
        -- javascript = { "prettierd", "prettier", stop_after_first = true },
      },
    },
  },

  { -- Autocompletion
    'saghen/blink.cmp',
    event = 'VimEnter',
    version = '1.*',
    dependencies = {
      -- Snippet Engine
      {
        'L3MON4D3/LuaSnip',
        version = '2.*',
        build = (function()
          -- Build Step is needed for regex support in snippets.
          -- This step is not supported in many windows environments.
          -- Remove the below condition to re-enable on windows.
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        dependencies = {
          -- `friendly-snippets` contains a variety of premade snippets.
          --    See the README about individual language/framework/plugin snippets:
          --    https://github.com/rafamadriz/friendly-snippets
          -- {
          --   'rafamadriz/friendly-snippets',
          --   config = function()
          --     require('luasnip.loaders.from_vscode').lazy_load()
          --   end,
          -- },
        },
        opts = {},
      },
      'folke/lazydev.nvim',
    },
    --- @module 'blink.cmp'
    --- @type blink.cmp.Config
    opts = {
      keymap = {
        -- 'default' (recommended) for mappings similar to built-in completions
        --   <c-y> to accept ([y]es) the completion.
        --    This will auto-import if your LSP supports it.
        --    This will expand snippets if the LSP sent a snippet.
        -- 'super-tab' for tab to accept
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- For an understanding of why the 'default' preset is recommended,
        -- you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        --
        -- All presets have the following mappings:
        -- <tab>/<s-tab>: move to right/left of your snippet expansion
        -- <c-space>: Open menu or open docs if already open
        -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
        -- <c-e>: Hide menu
        -- <c-k>: Toggle signature help
        --
        -- See :h blink-cmp-config-keymap for defining your own keymap
        preset = 'default',

        -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
        --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
      },

      appearance = {
        -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
        -- Adjusts spacing to ensure icons are aligned
        nerd_font_variant = 'mono',
      },

      completion = {
        -- By default, you may press `<c-space>` to show the documentation.
        -- Optionally, set `auto_show = true` to show the documentation after a delay.
        documentation = { auto_show = false, auto_show_delay_ms = 500 },
      },

      sources = {
        default = { 'lsp', 'path', 'snippets', 'lazydev' },
        providers = {
          lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
        },
      },

      snippets = { preset = 'luasnip' },

      -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
      -- which automatically downloads a prebuilt binary when enabled.
      --
      -- By default, we use the Lua implementation instead, but you may enable
      -- the rust implementation via `'prefer_rust_with_warning'`
      --
      -- See :h blink-cmp-config-fuzzy for more information
      fuzzy = { implementation = 'lua' },

      -- Shows a signature help window while you type arguments for a function
      signature = { enabled = true },
    },
  },

  { -- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command in the config to whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    'folke/tokyonight.nvim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('tokyonight').setup {
        styles = {
          comments = { italic = true }, -- enable italics in comments
        },
      }

      -- Load the colorscheme here.
      -- Like many other themes, this one has different styles, and you could load
      -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
      vim.cmd.colorscheme 'tokyonight-night'
    end,
  },

  -- Highlight 'TODO', notes, etc in comments
  {
    "folke/todo-comments.nvim",
    version = '1.4',
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      signs = true,
      keywords = {
        ABCTODONOW = {
          icon = " ", -- icon used for the sign, and in search results
          color = "todonow", -- can be a hex color, or a named color (see below)
          alt = { "ABC TODO NOW", "abc todo now"  }, -- a set of other keywords that all map to this FIX keywords
          -- signs = false, -- configure signs for some keywords individually
        },
        --HACK = { icon = " ", color = "warning" },
        ABCTODO = { icon = "", color = "abctodo", alt = { "ABC TODO", "abc todo" } },
        TEST_ABCTODO = { icon = "", color = "abctest", alt = { "ABC TODO TEST", "abc todo test" } },
        TRACE_ABCTODO = { icon = "󰍉", color = "todotrace", alt = { "ABC TODO TRACE", "ABC TODO ENHANCE", "abc todo trace", "abc todo enhance" } },
        -- TODO = { icon = " ", color = "info" },
        -- HACK = { icon = " ", color = "warning" },
        -- WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
        -- PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        -- NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
        -- TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
      },
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
      highlight = {
        pattern = [[.*<(KEYWORDS)\s*]],
      },
      colors = {
        todonow = {"#53c9c7"},
        todotrace = {"#35e880"},
        abctodo = {"#de5b5b"},
        abctest = {"#fcba03"},
      },
      merge_keywords = false,
    }
  },

  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    config = function()
      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
      --  - ci'  - [C]hange [I]nside [']quote
      require('mini.ai').setup { n_lines = 500 }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      require('mini.surround').setup({

       -- Module mappings. Use `''` (empty string) to disable one.
      mappings = {
        add = 'gsa', -- Add surrounding in Normal and Visual modes
        delete = 'gsd', -- Delete surrounding
        find = 'sf', -- Find surrounding (to the right)
        find_left = 'gsF', -- Find surrounding (to the left)
        highlight = 'gsh', -- Highlight surrounding
        replace = 'gsr', -- Replace surrounding

        suffix_last = '', -- Suffix to search with "prev" method
        suffix_next = '', -- Suffix to search with "next" method
      },
      })

      require('mini.sessions').setup({ autoread = true, autowrite = false, file = ".session.vim"})
      -- ABC TODO why does autoread not work?  Do I need autowrite?

      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require 'mini.statusline'
      -- set use_icons to true if you have a Nerd Font
      statusline.setup { use_icons = vim.g.have_nerd_font }

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end

      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_git = function() return "" end
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_diff = function() return "" end
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_diagnostics = function() return "" end
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_lsp = function() return "" end
      -- ABC TODO can I add the function name here?

      -- require('mini.jump2d').setup({  -- I think I like flash more
      --   allowed_lines = {
      --     blank = false, -- Blank line (not sent to spotter even if `true`)
      --     cursor_before = true, -- Lines before cursor line
      --     cursor_at = true, -- Cursor line
      --     cursor_after = true, -- Lines after cursor line
      --     fold = true, -- Start of fold (not sent to spotter even if `true`)
      --   },
      --   view = { n_steps_ahead = 0},
      --   mappings = {
      --     start_jumping = '<leader><CR>',
      --   },
      -- })
      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
    -- event = { "StdinReadPost" }, --   WinLeave
    -- lazy = false,
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = 
      {
        jump = {
          -- save location in the jumplist
          jumplist = false,
          -- jump position
          pos = "start", ---@type "start" | "end" | "range"
          -- add pattern to search history
          history = false,
          -- add pattern to search register
          register = false,
          -- clear highlight after jump
          nohlsearch = false,
          -- automatically jump when there is only one match
          autojump = false,
          -- You can force inclusive/exclusive jumps by setting the
          -- `inclusive` option. By default it will be automatically
          -- set based on the mode.
          inclusive = nil, ---@type boolean?
          -- jump position offset. Not used for range jumps.
          -- 0: default
          -- 1: when pos == "end" and pos < current position
          offset = nil, ---@type number
        },
        label = {
          -- allow uppercase labels
          uppercase = false,
          -- add any labels with the correct case here, that you want to exclude
          exclude = "",
          -- add a label for the first match in the current window.
          -- you can always jump to the first match with `<CR>`
          current = true,
          -- show the label after the match
          after = true, ---@type boolean|number[]
          -- show the label before the match
          before = false, ---@type boolean|number[]
          -- position of the label extmark
          style = "overlay", ---@type "eol" | "overlay" | "right_align" | "inline"
          -- flash tries to re-use labels that were already assigned to a position,
          -- when typing more characters. By default only lower-case labels are re-used.
          reuse = "lowercase", ---@type "lowercase" | "all" | "none"
          -- for the current window, label targets closer to the cursor first
          distance = true,
          -- minimum pattern length to show labels
          -- Ignored for custom labelers.
          min_pattern_length = 0,
          -- Enable this to use rainbow colors to highlight labels
          -- Can be useful for visualizing Treesitter ranges.
          rainbow = {
            enabled = false,
            -- number between 1 and 9
            shade = 5,
          },
          -- With `format`, you can change how the label is rendered.
          -- Should return a list of `[text, highlight]` tuples.
          format = function(opts)
            return { { opts.match.label, opts.hl_group } }
          end,
        },
        modes = {
          char = { enabled = false, },
        }
      },
    keys = {
      { "<leader><CR>", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" }, -- x is visual, not select.  o is operator pending
    },
  },
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    main = 'nvim-treesitter', -- Sets main module to use for opts
    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
    opts = {
      -- ensure_installed = { 'bash', 'c', 'cpp', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' },
      -- Autoinstall languages that are not installed
      auto_install = true,
      -- highlight = {
      --   enable = true,
      --   -- Some languages depend on vim's regex highlighting system (such as Ruby) for indent rules.
      --   --  If you are experiencing weird indenting issues, add the language to
      --   --  the list of additional_vim_regex_highlighting and disabled languages for indent.
      --   additional_vim_regex_highlighting = { 'ruby', 'cpp', 'c', },
      -- },
      -- indent = { enable = true, disable = { 'ruby', 'cpp', 'c', } },
    },
    init = function()
    vim.filetype.add({
      extension = {
        note = "note", -- Maps *.note files to the "note" filetype.  Use these for half-markdown todo lists in vim
      },
    })
    vim.treesitter.language.register("markdown", "note")

    vim.api.nvim_create_autocmd('FileType', { 
      callback = function() 
        -- Enable treesitter highlighting and disable regex syntax
        pcall(vim.treesitter.start)
        -- Enable treesitter-based indentation
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" 
      end, 
    }) 
    local ensureInstalled = { 'bash', 'c', 'cpp', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
    local alreadyInstalled = require('nvim-treesitter.config').get_installed()
    local parsersToInstall = vim.iter(ensureInstalled)
    :filter(function(parser)
      return not vim.tbl_contains(alreadyInstalled, parser)
    end)
    :totable()
    require('nvim-treesitter').install(parsersToInstall)

  -- ...
  end,
    -- There are additional nvim-treesitter modules that you can use to interact
    -- with nvim-treesitter. You should go explore a few and see what interests you:
    --
    --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
  },


  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  -- require 'kickstart.plugins.debug',
  -- require 'kickstart.plugins.indent_line',
  -- require 'kickstart.plugins.lint',
  -- require 'kickstart.plugins.autopairs',
  -- require 'kickstart.plugins.neo-tree',
  -- require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  -- { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search
},
{
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

require('mini.sessions').setup({ autoread = true, autowrite = false, file = ".session.vim"})


vim.keymap.set('n', '<leader>Sw', ':lua MiniSessions.write(".session.vim")<cr>', { desc = 'Write Session'})
vim.keymap.set('n', '<leader>Sr', ':lua MiniSessions.read()<cr>', { desc = 'Read Session'})
    -- :lua print(vim.inspect(MiniSessions.detected)) -- print table of sessions

vim.keymap.set('n', '<leader>gl', ':Telescope git_signs<cr>', { desc = 'List diffs in current buffer'})
vim.keymap.set('n', '<leader>gL', function()
  require('gitsigns').setqflist('all',{open = false})
  vim.cmd("sleep 500m")  -- ABC TODO quickfix list isn't blocking apparently, need to delay so I don't have stale results
  require('telescope.builtin').quickfix()
end, { desc = 'List diffs in all buffers' })


vim.cmd('badd ~/.config/nvim/init.lua') -- add this to the open buffers so I can jump to it from any file
vim.cmd('badd ~/Documents/todo_now.md') -- add this to the open buffers so I can jump to it from any file



vim.keymap.set('n', '<leader>e', ':Neotree toggle reveal=true<cr>', { desc = 'Toggle file [e]xplorer'})
vim.keymap.set('n', '<leader>wD', ':bp|bd #<CR>', { desc = '[D]elete/close current buffer'})


-- *gui-colors*
-- Suggested color names (these are available on most systems):
--     Red		LightRed	DarkRed
--     Green	LightGreen	DarkGreen	SeaGreen
--     Blue	LightBlue	DarkBlue	SlateBlue
--     Cyan	LightCyan	DarkCyan
--     Magenta	LightMagenta	DarkMagenta
--     Yellow	LightYellow	Brown		DarkYellow
--     Gray	LightGray	DarkGray
--     Black	White
--     Orange	Purple		Violet
--
-- Colors which define Nvim's default color scheme:
--     NvimDarkBlue    NvimLightBlue
--     NvimDarkCyan    NvimLightCyan
--     NvimDarkGray1   NvimLightGray1
--     NvimDarkGray2   NvimLightGray2
--     NvimDarkGray3   NvimLightGray3
--     NvimDarkGray4   NvimLightGray4
--     NvimDarkGreen   NvimLightGreen
--     NvimDarkMagenta NvimLightMagenta
--     NvimDarkRed     NvimLightRed
--     NvimDarkYellow  NvimLightYellow
--

 -- Default gruvbox recolors
vim.cmd([[colorscheme gruvbox]])
vim.cmd([[ highlight CursorLine guibg=NvimDarkGray3 ]])
-- vim.cmd([[ highlight CursorLineNr guibg=#fcba03 ]])
vim.cmd([[ highlight CursorLineNr guibg=NvimLightGreen]])

vim.keymap.set('n', '<leader>zg', ':colorscheme gruvbox<cr>:hi CursorLine guibg=NvimDarkGray3<cr>:hi CursorLineNr guibg=NvimLightGreen<cr>', { desc = 'colorscheme gruvbox'})
vim.keymap.set('n', '<leader>zc', ':colorscheme cyberdream<cr>:hi CursorLineNr guibg=NvimLightCyan<cr>', { desc = 'colorscheme cyberdream'})
vim.keymap.set('n', '<leader>zo', ':colorscheme oxocarbon<cr>:hi CursorLineNr guibg=DarkCyan<cr>', { desc = 'colorscheme oxocarbon'})
vim.keymap.set('n', '<leader>zd', ':colorscheme dracula<cr>:hi CursorLineNr guibg=NvimDarkCyan<cr>', { desc = 'colorscheme dracula'})


-- only highlight the line in the active panel.

local group = vim.api.nvim_create_augroup("CursorLine", { clear = true })
vim.api.nvim_create_autocmd("WinEnter", {
  group = group,
  callback = function() vim.opt_local.cursorline = true end,
})
vim.api.nvim_create_autocmd("WinLeave", {
  group = group,
  callback = function() vim.opt_local.cursorline = false end,
})

--  show line numbers in help pages, since I'm relying on line highlighting to know which pane I'm in
vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  callback = function()
    vim.opt_local.number = true
  end,
})

-- I think there's a better way to do this with ftplugin, but this is fine
vim.api.nvim_create_autocmd("FileType", {
  pattern = {"markdown", "note"},
  callback = function()
  vim.bo.tabstop = 3
  vim.bo.softtabstop = 3
  vim.bo.shiftwidth = 3
  vim.bo.expandtab = true
  end,
})


-- These are fine I guess, even though I don't love letting ai pick them for me 
vim.api.nvim_set_hl(0, "FlashLabel", { fg = "#FF007F", bg = "#202030", bold = true })
vim.api.nvim_set_hl(0, "FlashMatch", { fg = "#00FFFF", bg = "#303050" })
vim.api.nvim_set_hl(0, "FlashCurrent", { fg = "#FFFFFF", bg = "#FF5555" })

-- remap Ctrl Space to make Windows Terminal work.  Maybe not needed anymore if I've got wezterm
vim.keymap.set({'n', 'v'}, '<A-)>', ':MkdnToggleToDo<CR>')


-- ABC TODO maybe a way to toggle this with an autocommand.  Switching themes overwrites it so maybe that's fine for now 
vim.keymap.set('n', '<leader>zt', function() vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' }) end, { desc = '[T]ransparency'})
vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
-- vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
-- vim.api.nvim_set_hl(0, 'FloatBorder', { bg = 'none' })
-- vim.api.nvim_set_hl(0, 'Pmenu', { bg = 'none' })

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
-- 
