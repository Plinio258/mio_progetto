;disegnare funzioni matematiche con il linguaggio Lisp
; Autore : Roberto Rossi
; Versione : 1.0.0
(defun c:DrawFx ( / funzione mini mass passo)
;"x"
;"(sin x)"
;"(sin (expt x 2.0))"
;"(log (1+ x))"

  (setq funzione (getstring
"\nFunzione da disegnare(racchiusa tra doppi apici) : "
));endset
(setq mini (getreal "\nInizio calcolo funzione > 0: "))
(if (or (not mini) (<= mini 0))
(setq mini 0.01)
);endif
(setq mass (getreal "\nFine calcolo funzione > 0: "))
(if (not mass)
(setq mass 10)
);endif
(setq passo (getreal "\nIntervallo (es. : 0.1) : "))
(if (not passo)
(setq passo 0.1)
);endif
(if (/= funzione "")
(progn
(resetVar)
(rfx funzione mini mass passo)
(princ "\nDisegno funzione concluso con successo.")
);endp
);endif
(prin1)
);enddef
;imposta le variabili di sistema in modo che non
interferiscano
;con la procedura
(defun resetVar ( )
(setvar "OSMODE" 0)
(setvar "UCSICON" 0)
(setvar "CMDECHO" 0)
)
;disegna gli assi cartesiani
(defun drawAxis ( ext dmaxx dmaxy / x xmin y ymin)
(setq x (+ (* (/ dmaxx 100) ext) dmaxx))
(setq y (+ (* (/ dmaxy 100) ext) dmaxy))
(command "_line" (list 0 0 0) (list x 0 0)
""
"_change" (entlast) "" "_p" "_C" "1" "" "_line"
(list 0 (* -1 y) 0) (list 0 y 0)
"" "_change" (entlast) "" "_p" "_C" "1" ""
)
);endd
;disegna una funzione matematica
;
;Parametri :
; funzione = funzione da rappresentare es. : "(sin x")
; xmin = valore di x per l'inizio del calcolo
; xmax = valore di x per la fine del calcolo
; passo = passo tra un calcolo e il successivo
(defun rfx ( funzione xmin xmax passo / x y fxtmp ymax)
;trasforma la funzione da stringa a simboli LISP
(setq fxtmp (read funzione))
(setq x xmin)
(setq ymax 0)
;inizia la rappresentazione
(command "_line")
;continua il calcolo da xmin a xmax
(while (> xmax xmin)
(setq x xmin)
;valuta la funzione
(setq y (eval fxtmp))
(if (> y ymax)
(setq ymax y)
);endif
;disegna il punto
(command (list x y 0))
(setq xmin (+ xmin passo))
);endw
(command "");termina il disegno
;disegna gli assi cartesiani
(drawAxis 20 xmax ymax)
;modifica la visualizzazione
(command "_zoom" "_e" "_zoom" ".5x")
(prin1)
);enddef