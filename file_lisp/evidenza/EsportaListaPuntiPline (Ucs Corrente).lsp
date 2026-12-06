
(defun c:rpPunti (/	   lista    NroEnt   Count    NomeLista
		  Entita   TE	    Index    p	      Ent      CurOsmode
		  CurLayer PosId    txt	     FR
		 )

  (vl-load-com)

  (setq NomeFile (getfiled "\nSeleziona file: " "" "txt" 1))

  (if (= NomeFile nil)
    (exit)
  )

  (Prompt "\nSeleziona polilinee: ")
  (While (= Lista NIL)
    (Setq Lista (ssget))
  )

  (setq CurOsmode (getvar "osmode"))
  (setq CurLayer (getvar "clayer"))
  (command "_osnap" "_none")

  (setq FR (open NomeFile "w"))

  (Setq NroEnt (sslength Lista))
  (Setq Count 0)
  (Repeat NroEnt
    (progn
      (Setq NomeLista (ssname Lista Count))
      (Setq Entita (entget NomeLista))
      (Setq TE (cdr (assoc 0 Entita)))
      (setq Index 0)
      (cond
	((= TE "LWPOLYLINE")
	 (progn
	   (while (nth index Entita)
	     (Progn
	       (setq p (nth index entita))
	       (if (= (car p) 10)
		 (progn
		   (setq pt1 (trans (cdr p) 0 1))
		   (setq Count (+ 1 Count))
(setq txt (strcat (rtos Count 2 0)
				     ";"
				     (rtos (car Pt1) 2)
				     ";"
				     (rtos (cadr Pt1) 2)
				     ";0.0"
			     )
		   )
		   (repeat 3 (setq txt (vl-string-subst "," "." txt)))
		   (write-line txt FR)
		 )
	       )
	       (setq index (+ 1 index))

	     )
	   )
	 )
	)
	((= TE "POLYLINE")
	 (progn
	   ;(write-line (strcat "Entita " (rtos count 2)) FR)
	   (If (/= (cdr (assoc 66 Entita)) nil)
	     (progn
	       (Setq NomeEnt (EntNext NomeLista))
	       (Setq Ent (EntGet NomeEnt))
	       (while (/= (cdr (assoc 0 Ent)) "SEQEND")
		 (Progn
		   (setq Pt1 (cdr (assoc 10 ent)))
(setq Count (+ 1 Count))
		   (setq txt (strcat (rtos Count 2 0)
					 ";"
				     (rtos (car Pt1) 2)
				     ";"
				     (rtos (cadr Pt1) 2)
				     ";"
				     (rtos (caddr Pt1) 2)
			     )
		   )
		   (repeat 3 (setq txt (vl-string-subst "," "." txt)))
		   (write-line txt FR)
		   (setq NomeEnt (EntNext NomeEnt))
		   (Setq Ent (EntGet NomeEnt))
		 )
	       )
	     )
	   )
	 )
	)
      )
      (setq Count (1+ Count))
    )
  )
  (close FR)
  (setvar "osmode" CurOsmode)
  ;(command "_layer" "_m" CurLayer "")
)
(princ "\nDigitare: rpPunti")
(princ)