-- tinymist-flow terminal Reader: optional checkout integration.
-- The renderer opens a native pane; Mosh/tmux image transport is unsupported.
if vim.g.vscode then
  return
end
local checkout = vim.fn.expand("~/Developer/tinymist-engine-mobile")
local editor = checkout .. "/editors/neovim"
if vim.fn.filereadable(editor .. "/lua/tinymist/reader.lua") == 0 then
  return
end
vim.opt.rtp:prepend(editor)
local main = vim.fs.find("main.typ", { path = vim.fn.getcwd(), upward = true, type = "file" })[1]
local project_root = main and vim.fs.dirname(main) or vim.fn.getcwd()
local playwright = vim.env.FLOW_READER_PLAYWRIGHT_MODULE
local cached_playwright = vim.fn.expand("~/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs")
if not playwright and vim.fn.filereadable(cached_playwright) == 1 then
  playwright = cached_playwright
end
local packages = vim.fn.expand("~/Library/Application Support/typst/packages")
local native_iterm = vim.env.TERM_PROGRAM == "iTerm.app"
  and vim.env.ITERM_SESSION_ID ~= nil and vim.env.ITERM_SESSION_ID ~= ""
local options = {
  root = project_root,
  entry = main,
  playwright_module = playwright,
  package_path = vim.fn.isdirectory(packages) == 1 and packages or nil,
  auto_open = native_iterm,
}
if vim.fn.isdirectory(project_root .. "/fonts") == 1 then
  options.args = { "--font-path", project_root .. "/fonts" }
end
require("tinymist.reader").setup(options)
