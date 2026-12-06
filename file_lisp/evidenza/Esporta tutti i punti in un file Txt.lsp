(defun c:Ptt ()
   	(setvar "cmdecho" 0)
       	(if (setq nomefile(getfiled "Selezionare il nome File .txt" "" "txt" 1))(progn
       	(setq nome-f(open nomefile "w"))
   	(setq g1 (ssget "X" (list (cons 0 "POINT"))))
        
(setq dec 8)

(setq i 0)
	(repeat (sslength g1)
                (setq eee(entget (ssname g1 i)))
	  	(princ "\r Esportazione del punto ")(princ (1+ i))(princ " di ")(princ (sslength g1))
		(write-line (strcat (itoa (+ i 1)) "," (rtos (cadr (assoc 10 eee)) 2 dec)
				    ","
				    (rtos (caddr (assoc 10 eee)) 2 dec)
				    ","
				    (rtos (cadddr (assoc 10 eee)) 2 dec) ",") nome-f)
		(setq i(1+ i))
	)
	(close nome-f)
	))
 (princ)
)
(defun c:Puntitxtcod ()
   	(setvar "cmdecho" 0)
        (if (= hs nil)(setq hs(getreal "\n Altezza della scritta dei codici: ")))
       	(if (setq nomefile(getfiled "Selezionare il nome File .txt" "" "txt" 1))(progn
       	(setq nome-f(open nomefile "w"))
   	(setq g1 (ssget "X" (list (cons 0 "POINT"))))
        (setq i 0)
	(repeat (sslength g1)
                (setq eee(entget (ssname g1 i)))
	  	(princ "\r Esportazione del punto ")(princ (1+ i))(princ " di ")(princ (sslength g1))
		(write-line (strcat (itoa (1+ i)) ";"
			      	    (rtos (cadr (assoc 10 eee)) 2 2)
				    ";"
				    (rtos (caddr (assoc 10 eee)) 2 2)
				    ";"
				    (rtos (cadddr (assoc 10 eee)) 2 2)) nome-f)
	  	(command "_layer" "_m" "0_Codici_punti" \r)
	  	(command "_text" "_c" (list (cadr (assoc 10 eee)) (caddr (assoc 10 eee))) Hs "" (itoa (1+ i)) \r)
		(setq i(1+ i))
	)
	(close nome-f)
	))
 (princ)
)

;---------------------------------------------------------------------------------------------
(princ "\n Digitare Ptt per lanciare il programma")
(princ)
 