(load-module "pamixer")
(load-module "global-windows")
(load-module "xdgmenu")

(define-mult-keys *top-map*
                  '(("XF86AudioRaiseVolume"  . "pamixer-volume-up")
                    ("XF86AudioLowerVolume"  . "pamixer-volume-down")
                    ("XF86AudioMute"         . "pamixer-toggle-mute")
                    ("XF86AudioMicMute"      . "pamixer-source-toggle-mute")
                    ("XF86AudioPlay"         . "playerctl play-pause")
                    ("XF86AudioPause"        . "playerctl play-pause")
                    ("XF86AudioPrev"         . "playerctl previous")
                    ("XF86AudioNext"         . "playerctl next")
                    ("XF86MonBrightnessUp"   . "backlight/up")
                    ("XF86MonBrightnessDown" . "backlight/down")))

(define-mult-keys *root-map*
                  '(("C-s" . "exec xfce4-screenshooter")
                    ("c" . "exec emacsclient -ca '' -e '(eshell-new)'")
                    ("C-c" . "exec kitty")
                    ("e" . "exec emacsclient -ca ''")
                    ("r" . "xdgmenu")
                    ("W" . "global-windowlist")
                    ("s-f"               . "fullscreen")
                    ("s-t"               . "float-this")
                    ("s-T"               . "unfloat-this")))


(define-mult-keys *launch-map*
    '(("f" . "run-shell-command mullvadbrowser")
      ("g" . "run-shell-command gimp")
      ("a" . "run-shell-command pavucontrol")
      
      ("p" . "prj/open")))


(define-mult-keys *edit-map*
                  `(("s"   . ,(emacs-cmd "--no-splash -e 'sly'"))
                    ("d"   . ,(emacs-cmd "--no-splash --eval '(dired \".\" )'"))
                    ("p"   . ,(emacs-cmd "--no-splash --eval '(dired \"~/prj\" )'"))
                    ("o"   . ,(emacs-cmd "--no-splash ~/org/inbox.org"))
                    ("c"   . ,(emacs-cmd "--no-splash ~/.config/stumpwm/config"))))

(defvar *emacs*
  (let ((m (make-sparse-keymap)))
    (define-key m (kbd "RET") "exec emacsclient -ca ''")
    (define-key m (kbd "d") "exec emacsclient -ca '' -e '(dired nil)'")
    (define-key m (kbd "e") "exec emacsclient -ca '' -e '(eshell-new)'")
    (define-key m (kbd "a") "exec emacsclient -ca '' -e '(org-agenda)'")
    (define-key m (kbd "t") "exec emacsclient -ca '' -e '(eat)'") m))

(define-key *top-map* (kbd "s-e") '*emacs*)
