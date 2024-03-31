(loadconf "internal/modules.lisp")

(remap/init)
(nonascii/init)
(visual/init)
(modeline/init)

(mapc #'run-shell-command
      '("picom"
        "kwalletd5"
        "lxqt-powermanagement"
        "nextcloud"
        ))
