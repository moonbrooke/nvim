---@type vim.lsp.Config
return {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_dir = function(bufnr, on_dir)
        -- Fall back to the file's directory so standalone .rs files still start
        local root = vim.fs.root(bufnr, { "Cargo.toml", "rust-project.json" })
            or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
        if root and root ~= "" then
            on_dir(root)
        end
    end,
}
