(loadconf "internal/modules.lisp")

(remap/init)
(nonascii/init)
(visual/init)
(modeline/init)

(run-shell-command "pidof emacs || emacs --daemon")

(mapc #'run-shell-command
      '("picom"
        "kwalletd5"
        "lxqt-powermanagement"
        "blueman-applet"
        "nextcloud"
        "lxqt-notificationd"))
