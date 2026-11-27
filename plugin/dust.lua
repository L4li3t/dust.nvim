-- Add every self-contained theme directory to runtimepath so one install exposes
-- all five colorschemes.
local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":h:h")
local themes = { "dust", "dark_magic", "forest", "rest2", "utena" }
local runtimepath = vim.opt.runtimepath:get()

for _, theme in ipairs(themes) do
  local dir = root .. "/themes/" .. theme
  if vim.fn.isdirectory(dir) == 1 and not vim.tbl_contains(runtimepath, dir) then
    vim.opt.runtimepath:append(dir)
    table.insert(runtimepath, dir)
  end
end

vim.g.dust_nvim_root = root
