;Comando-;ept/eptcod
;Descrizione-;Esporta in un file Txt le coordinate dei punti selezionati nel disegno./Esporta in un file Txt le coordinate dei punti selezionati nel disegno ed inserisce dei numeri identificativi crescenti nei punti selezionati nel disegno.

;inserire altri comandi e descrizioni inserendo /

(defun c:ept ()
   	(setvar "cmdecho" 0)
	(setq error_originale *error*) ;salva la funzione corrente
       	(if (setq nomefile(getfiled "Selezionare il nome File .txt" "" "txt" 1))
	(progn
       	(setq nome-f(open nomefile "w"))
 	  	 
	(setq dec 6)
(if (> dec 8) (setq dec 8))
	(setq i 1)
	(setq loop T)				; Inizializza il loop per entrare nel while
   	(while loop	
	(setq pt1 (getpoint (strcat "\npunto " "n." (itoa i) ":")))

	(if (NULL pt1) (progn
	 (print (strcat "numero " (itoa (- i  1)) " punti esportati"))
	 (close nome-f)
	 (setq *error* error_originale)
	 (exit)
        ))

	 (write-line (strcat  (itoa i) ";" 
				(rtos (car pt1) 2 dec) ";" 
				(rtos (cadr pt1) 2 dec) ";" 
				(rtos (caddr pt1) 2 dec)) nome-f)

	 (setq i (+ i 1))	 
	
	 
	)  
(close nome-f)
(setq *error* error_originale)
  )
)
(princ)
 )
(princ)


(defun *error* ( msg / noerr) ;ridefinisce *error*
(setq noerr "")
(princ)
)
(princ)


(defun c:eptcod ()
   	(setvar "cmdecho" 0)
(setq LayerSelezionato (getvar "CLAYER"))
   	(setq error_originale *error*) ;salva la funzione corrente
(if (= hs nil)(setq hs(getreal "\n Altezza del testo: ")))
(if (not (tblsearch "LAYER" "Punti Selezionati"))(progn
(COMMAND "_LAYER" "n" "Punti Selezionati" "_COLOR" "30" "Punti Selezionati" "")
 ))
       	(if (setq nomefile(getfiled "Selezionare il nome File .txt" "" "txt" 1))
	(progn
       	(setq nome-f(open nomefile "w"))
 	  	 
	(setq dec 6)
(if (> dec 8) (setq dec 8))
	(setq i 1)
	(setq loop T)				; Inizializza il loop per entrare nel while
   	(while loop	
	(setq pt1 (getpoint (strcat "\npunto " "n." (itoa i) ":")))

	(if (NULL pt1) (progn
	 (print (strcat "numero " (itoa (- i  1)) " punti esportati"))
	 (close nome-f)
	 (setq *error* error_originale)
	 (exit)
        ))
	 (write-line (strcat  (itoa i) ";" 
				(rtos (car pt1) 2 dec) ";" 
				(rtos (cadr pt1) 2 dec) ";" 
				(rtos (caddr pt1) 2 dec)) nome-f)
(command "_layer" "_m" "Punti Selezionati" \r)
(command "_text" "_c" pt1 hs "" (itoa i) \r)
	 (setq i (+ i 1))	 
(setvar "CLAYER" LayerSelezionato)	
	 	)  
(close nome-f)
(setq *error* error_originale)
  )
)
(princ)
 )
(princ)



