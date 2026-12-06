;Comando-;ca
;Descrizione-;Somma l'area degli oggetti selezionati. Utilizza il comando "area".

;inserire altri comandi e descrizioni inserendo /

(defun c:CA ()
(setvar "cmdecho" 0)
(setq gr(ssget))
(setq Area 0 Perimetro 0)
(setq i 0)
(repeat (sslength gr)
(setq e0(ssname gr i))
(command "_area" "_o" e0)
(setq Area(+ Area (getvar "Area")))
(setq perimetro(+ perimetro (getvar "Perimeter")))
(setq i(1+ i))
)
(princ "\n Area Totale: ")(princ Area)(princ " mq")
(princ "\n Perimetro Totale: ")(princ perimetro)
(princ)
)
(princ)