(local utils (require "noahtheduke.utils"))
(import-macros {: when-require} "noahtheduke.util-macros")

(λ config []
  (when-require [url-open "url-open"]
    (url-open.setup {:exact_cursor_match true
                     :highlight {:link {:enabled false}
                                 :active {:enabled false}}})
    (url-open.enable_highlighting)
    (vim.api.nvim_create_user_command
      :OpenUrlUnderCursor url-open.open_url_under_cursor
      {:nargs 0})))

(comment
  (config))

(utils.dep
  "https://github.com/sontungexpt/url-open"
  {:config config
   :tag "v2.9.0"})
