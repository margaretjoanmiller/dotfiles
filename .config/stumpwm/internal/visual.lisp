(defun visual/init ()
  (load "~/.config/stumpwm/internal/catppuccin.lisp")

  (set-bg-color background)
  (set-fg-color foreground)

  (set-border-color color6)
  (set-win-bg-color color6)

  (set-focus-color color6)
  (set-unfocus-color background)

  ;; Doesn't change the color at start (??) TODO
  (set-float-focus-color color6)
  (set-float-unfocus-color background)
  (setf *normal-border-width*       3
        *float-window-border*       3
        *float-window-title-height* 15
        *window-border-style*       :none
        *window-format*             "%n:%t"))
