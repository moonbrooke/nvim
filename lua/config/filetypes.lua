-- NOTE: vim.filetype.add() implicitly anchors patterns (^...$), and patterns
-- are tried in priority order (default 0) before the extension table.
-- Positive priority wins deterministically over builtin patterns (e.g. .env).
vim.filetype.add({
    extension = {
        njk = "html",
    },
    pattern = {
        -- .env files
        [".*%.env"] = { "sh", { priority = 10 } },
        -- .env.* dotfiles (.env.local, ...)
        ["%.env%..*"] = { "sh", { priority = 10 } },
        -- files matching the old "*.tomg-config*" glob
        [".*tomg%-config.*"] = { "toml", { priority = 10 } },
        -- .ejs / .ejs.t files
        [".*%.ejs"] = { "embedded_template", { priority = 10 } },
        [".*%.ejs%.t"] = { "embedded_template", { priority = 10 } },
        -- VS Code snippet files
        [".*%.code%-snippets"] = { "json", { priority = 10 } },
    },
})

-- Extensionless files (e.g. "myfile", scripts without an extension) -> bash.
-- A plain Lua pattern such as "^[^.]+$" is silently never matched by
-- vim.filetype's pattern lookup, so use a function pattern instead.
-- Negative priority keeps builtin filename/extension detection (Makefile,
-- LICENSE, ...) taking precedence.
vim.filetype.add({
    pattern = {
        [".*"] = {
            function(path)
                local tail = path:match("[^/\\]*$")
                if tail ~= "" and not tail:find("%.") then
                    return "bash"
                end
            end,
            { priority = -1 },
        },
    },
})
