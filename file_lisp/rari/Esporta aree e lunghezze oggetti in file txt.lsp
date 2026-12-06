;Comando-;TLEN/TLEN2
;Descrizione-;Stampa a video la lunghezza totale degli oggetti selezionati./Salva in un file txt l'area e la lunghezza singolarmente degli oggetti selezionati.

;inserire altri comandi e descrizioni inserendo /



;|

TLEN.LSP - Total LENgth of selected objects
(c) 1998 Tee Square Graphics

|;

(defun C:TLEN (/ ss tl n ent itm obj l)
  (setq ss (ssget)
        tl 0
        n (1- (sslength ss)))
  (while (>= n 0)
    (setq ent (entget (setq itm (ssname ss n)))
          obj (cdr (assoc 0 ent))
          l (cond
              ((= obj "LINE")
                (distance (cdr (assoc 10 ent))(cdr (assoc 11 ent))))
              ((= obj "ARC")
                (* (cdr (assoc 40 ent))
                   (if (minusp (setq l (- (cdr (assoc 51 ent))
                                          (cdr (assoc 50 ent)))))
                     (+ pi pi l) l)))
              ((or (= obj "CIRCLE")(= obj "SPLINE")(= obj "POLYLINE")
                   (= obj "LWPOLYLINE")(= obj "ELLIPSE"))
                (command "_.area" "_o" itm)
                (getvar "perimeter"))
              (T 0))
          tl (+ tl l)
          n (1- n)))
  (alert (strcat "La lunghezza totale degli oggetti selezionati è " (rtos tl)))
  (princ)
)

(defun C:TLEN2 (/ ss tl n ent itm obj l ar)
  
  (setq ss (ssget)
        tl 0
        n (1- (sslength ss)))
		(setq ar 0)
		(setvar "cmdecho" 0)
		(setq filen(getfiled "Type or Select Text File Name" "" "txt" 1))
  (setq f1 (open filen "w"))
  
   (write-line (strcat "nr.  |  oggetto         |  area         |  lunghezza") f1)
   (setq KK 1)
  (while (>= n 0)
    (setq ent (entget (setq itm (ssname ss n)))
          obj (cdr (assoc 0 ent))
          l (cond
              ((= obj "LINE")
                (distance (cdr (assoc 10 ent))(cdr (assoc 11 ent)))
				 
				)
              ((= obj "ARC")
                (* (cdr (assoc 40 ent))
                   (if (minusp (setq l (- (cdr (assoc 51 ent))
                                          (cdr (assoc 50 ent)))))
                     (+ pi pi l) l))
					 
					 )
              ((or (= obj "CIRCLE")(= obj "SPLINE")(= obj "POLYLINE")
                   (= obj "LWPOLYLINE")(= obj "ELLIPSE"))
                (command "_.area" "_o" itm)
                (getvar "perimeter")
				)
              (T 0))
           tl (+ tl l)
          n (1- n))
		  
		  (cond
              ((= obj "LINE")
                (setq ar 0) 
				)
              ((= obj "ARC")
                 (setq ar 0) 
					 )
              ((or (= obj "CIRCLE")(= obj "SPLINE")(= obj "POLYLINE")
                   (= obj "LWPOLYLINE")(= obj "ELLIPSE"))
                (command "_.area" "_o" itm)
                (setq ar(getvar "area")) 
				)
              (T 0))
			
		  		  (write-line (strcat (itoa KK) "    |  " obj  "    |  " (rtos ar 2 6) "    |  " (rtos l 2 6)) f1) 
		  (setq KK (+ KK 1))
		 		  )
		  		  (close f1)
   (princ)
)
(princ)

