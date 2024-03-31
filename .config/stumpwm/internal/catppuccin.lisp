; Special
(setq background "#24273a")
(setq foreground "#cad3f5")

; Colors
(setq color0 "#494D64")
(setq color1 "#ED8796")
(setq color2 "#A6DA95")
(setq color3 "#EED49F")
(setq color4 "#8AADF4")
(setq color5 "#F5BDE6")
(setq color6 "#8BD5CA")
(setq color7 "#B8C0E0")
(setq color8 "#5B6078")
(setq color9 "#ED8796")
(setq color10 "#A6DA95")
(setq color11 "#EED49F")
(setq color12 "#8AADF4")
(setq color13 "#F5BDE6")
(setq color14 "#8BD5CA")
(setq color15 "#A5ADCB")

(setf *colors* '(
                 "#494D64"
                 "#ED8796"
                 "#A6DA95"
                 "#EED49F"
                 "#8AADF4"
                 "#F5BDE6"
                 "#8BD5CA"
                 "#B8C0E0"
                 "#5B6078"
                 "#ED8796"
                 "#A6DA95"
                 "#EED49F"
                 "#8AADF4"
                 "#F5BDE6"
                 "#8BD5CA"
                 "#A5ADCB"))

(dolist (screen *screen-list*)
  (update-color-map screen))
