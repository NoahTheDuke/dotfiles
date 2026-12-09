-- [nfnl] fnl/noahtheduke/plugins/url-open.fnl
local utils = require("noahtheduke.utils")
local function config()
  local errors_1_ = {}
  local _2_, url_open
  local function _3_()
    return require("url-open")
  end
  local function _4_(err_2_auto)
    if (nil == err_2_auto) then
      _G.error("Missing argument err_2_auto on fnl/noahtheduke/plugins/url-open.fnl:5", 2)
    else
    end
    return table.insert(errors_1_, debug.traceback(err_2_auto))
  end
  _2_, url_open = xpcall(_3_, _4_)
  if _2_ then
    url_open.setup({exact_cursor_match = true, highlight = {link = {enabled = false}, active = {enabled = false}}})
    url_open.enable_highlighting()
    return vim.api.nvim_create_user_command("OpenUrlUnderCursor", url_open.open_url_under_cursor, {nargs = 0})
  elseif next(errors_1_) then
    return vim.notify(errors_1_[1], vim.log.levels.ERROR)
  else
    return nil
  end
end
--[[ (config) ]]
return utils.dep("https://github.com/sontungexpt/url-open", {config = config, tag = "v2.9.0"})
