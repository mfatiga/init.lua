return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- Upstream does not support lazy-loading.
  build = ':TSUpdate',
  config = function()
    local ts = require('nvim-treesitter')
    ts.setup({})
    ts.install({
      'bash', 'c', 'diff', 'elixir', 'erlang', 'go', 'heex',
      'html', 'json', 'lua', 'luadoc', 'markdown', 'markdown_inline',
      'python', 'query', 'regex', 'rust', 'toml', 'vim', 'vimdoc', 'yaml', 'zig',
    })

    local available = {}
    for _, lang in ipairs(ts.get_available()) do
      available[lang] = true
    end
    local installing = {}
    local function has_parser(lang)
      local ok, loaded = pcall(vim.treesitter.language.add, lang)
      return ok and loaded
    end

    local function attach(buf, lang)
      if not vim.api.nvim_buf_is_valid(buf)
        or vim.treesitter.language.get_lang(vim.bo[buf].filetype) ~= lang then
        return
      end
      local ok, err = pcall(vim.treesitter.start, buf, lang)
      if not ok then
        vim.notify(('Tree-sitter (%s): %s'):format(lang, err), vim.log.levels.WARN)
        return
      end
      -- Keep Ruby's built-in indentation; Tree-sitter indentation is experimental.
      if vim.bo[buf].filetype ~= 'ruby' and vim.treesitter.query.get(lang, 'indents') then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('LeetVimTreesitter', { clear = true }),
      callback = function(args)
        if vim.bo[args.buf].buftype ~= '' then return end
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then return end
        if has_parser(lang) then
          attach(args.buf, lang)
        elseif available[lang] then
          -- Preserve automatic installation for newly encountered languages.
          installing[lang] = installing[lang] or ts.install({ lang })
          installing[lang]:await(vim.schedule_wrap(function(err)
            installing[lang] = nil
            if not err and has_parser(lang) then
              attach(args.buf, lang)
            end
          end))
        end
      end,
    })
  end,
}
