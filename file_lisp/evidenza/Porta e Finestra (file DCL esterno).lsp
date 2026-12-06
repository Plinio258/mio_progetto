;Comando-;pp1/ff1
;Descrizione-;Inserisce una porta./Inserisce una finestra.

;inserire altri comandi e descrizioni inserendo /


(defun c:pp1 ()
 
(setvar "cmdecho" 0)
  ;;;--- Load the dcl file
  (setq dcl_id (load_dialog "Porta_Finestra.dcl"))

  ;;;--- Load the dialog definition if it is not already loaded
  (if (not (new_dialog "Porta_Finestra" dcl_id) ) (exit))

(setq ddiag 0)
  ;;;--- If an action event occurs, do this function
  (action_tile "Esci" "(setq ddiag 1)(done_dialog)")
  (action_tile "Disegna" "(setq ddiag 2)(saveVars)(done_dialog)") 

  ;;;--- Display the dialog box
  (start_dialog)

  ;;;--- If the cancel button was pressed - display message
  (if (= ddiag 1) (progn
(exit)
))

 
  (setq elemento1 (car (entsel "Seleziona la linea interna: ")))
  (setq elemento2 (car (entsel "\nSeleziona la linea esterna: ")))
  (setq line1 (entget elemento1))
  (setq line2 (entget elemento2))

  (setq p1 (cdr (assoc 10 line1)))
  (setq p2 (cdr (assoc 11 line1)))
  (setq p1b (cdr (assoc 10 line2)))
  (setq p2b (cdr (assoc 11 line2)))
  (setq pt1 (getpoint "\nSeleziona punto di inserimento: "))

  (setq ang (angle p1 p2))
  (setq pg (* (atan 1.000) 4.000))
  (setq angort (+ ang (/ pg 2.0)))
  (setq pt_102 (polar pt1 angort 1.0))
  (setq ptinters (inters pt1 pt_102 p1b p2b nil))
  
;(setq larghezza (getreal "\nInserisci larghezza porta: "))
(setq larghezza larghp)

(setvar "cmdecho" 0)

(if (not (tblsearch "LAYER" "Infissi"))(progn
(COMMAND "_LAYER" "n" "Infissi" "_COLOR" "3" "Infissi" "")
 ))

   (setq pt1_Larghezza (polar pt1 ang larghezza))
   (setq pt2_Larghezza (polar ptinters ang larghezza))
    (command "_line" pt1_Larghezza pt2_Larghezza "")
(setq sguincio1 (entlast))
  (command "_line" pt1 ptinters "")
(setq sguincio2 (entlast))

(setq lname1 (cdr (assoc 8 (entget elemento1))))
   (command "_CHANGE" sguincio1 sguincio2 "" "PROP" "LAYER" lname1 "")

(setq puntomedio1 (ptomedio pt1 pt1_Larghezza))
(setq puntomedio2 (ptomedio ptinters pt2_Larghezza))

(command "_trim" elemento1 elemento2 sguincio1 sguincio2 "" puntomedio1 puntomedio2 "")

(setq pt_anta2 (polar pt1 angort larghezza))
(setq pt_anta3 (polar pt_anta2 ang 0.05))
(setq pt_anta4 (polar pt_anta3 angort (* larghezza -1.0)))

(command "_pline" pt1 pt_anta2 pt_anta3 pt_anta4 "CH")
(setq porta (entlast))
(command "_change" (entlast) "" "_pr" "_layer" "Infissi" "")

(setq puntomedio3 (ptomedio pt2_Larghezza pt1_Larghezza))

(setq angarc1 (angle p1 puntomedio3))
(setq angarc2 (/ (+ angort angarc1) 2.0))
(setq pt_arc (polar pt1 angarc2 larghezza))
(command "_arc" pt_anta3 pt_arc pt1_Larghezza)
(setq ingombro (entlast))
(command "_change" (entlast) "" "_pr" "_layer" "Infissi" "")
(command "_regen")

;(setq spostpt (getstring "\nSpostare 1) Punto Medio Parete    2) Estremo Opposto ? (Tasto destro per proseguire)"))

(cond
(
(= choice1 1)(setq specc1 pt1)
(setq specc2 pt1_Larghezza)
) 

(
(= choice2 1)(command "_move" porta ingombro "" pt1 (ptomedio pt1 ptinters))
(setq specc1 (ptomedio pt1 ptinters))
(setq specc2 (ptomedio pt1_Larghezza pt2_Larghezza))
) 

(
(= choice3 1)(command "_move" porta ingombro "" pt1 ptinters)
(setq specc1 ptinters)
(setq specc2 pt2_Larghezza)
)
)
(command "_regen")
 
(cond
((= choice5 1)
  
) 
((= choice4 1)
(command "_mirror" porta ingombro "" specc1 specc2 "_y")
)
)
(command "_regen")

(setq specchio1 (getstring "\nSpecchio <n>? "))
(if (OR (= specchio1 "s") (= specchio1 "S"))
(progn
(command "_mirror" porta ingombro "" puntomedio1 puntomedio2 "_y")
)
)

(setq puntomedioq1 (ptomedio pt1_Larghezza pt2_Larghezza))
(setq puntomedioq2 (ptomedio pt1 ptinters ))
(setq puntomedioq3 (ptomedio puntomedioq1 puntomedioq2 ))
(setq angLq (+(angle puntomedioq1 puntomedioq2) (/ pg 2.0)))
(setq puntomedioq4 (polar puntomedioq3 angLq (/ larghezza 2.0)))
(setq puntomedioq5 (polar puntomedioq3 angLq (/ larghezza -2.0)))
(command "_line" puntomedioq4 puntomedioq5 "")

(command "_CHANGE" (entlast) "" "PROP" "LAYER" "Infissi" "")
(command "_regen")

(entmake (list
	     (cons 0 "MTEXT")
	     (cons 100 "AcDbEntity")
	     (cons 100 "AcDbMText")
	     (cons 7 "Arial")
	     (cons 8 "Testo")
	     (cons 71 5)
	     (cons 72 5)
	     (cons 73 1)
	     (cons 10 (polar puntomedioq3 (+ angLq (/ pg 2.0)) 0.15))
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 angLq)
	     ;;larghezza finestra testo
	     (cons 41 larghezza)
	     (cons 40 0.20)
	     (cons 44 1.0)
	     (cons 1 slarghp)
	   )
  )
  
  (entmake (list
	     (cons 0 "MTEXT")
	     (cons 100 "AcDbEntity")
	     (cons 100 "AcDbMText")
	     (cons 7 "Arial")
	     (cons 8 "Testo")
	     (cons 71 5)
	     (cons 72 5)
	     (cons 73 1)
	     (cons 10 (polar puntomedioq3 (- angLq (/ pg 2.0)) 0.15))
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 angLq)
	     ;;larghezza finestra testo
	     (cons 41 larghezza)
	     (cons 40 0.20)
	     (cons 44 1.0)
	     (cons 1 saltezp)
	   )
  )
;(setq specchio2 (getstring "\nSpecchiare rispetto all'asse del muro <n>? "))
;(if (OR (= specchio2 "s") (= specchio2 "S"))
;(progn
;(command "_mirror" porta ingombro "" specc1 specc2 "_y")
;)
;)
(command "_regen")
(princ)
)
(princ)

(defun saveVars ()
  ;;;--- Save the input from the dialog box
(setq sscala(get_tile "edt1"))  
(setq slarghp(get_tile "edt2"))
(setq saltezp(get_tile "edt3"))

(setq choice1 (atoi(get_tile "A")))  // 0 = not chosen    1 = chosen   
(setq choice2 (atoi(get_tile "B")))  // 0 = not chosen    1 = chosen
(setq choice3 (atoi(get_tile "C")))  // 0 = not chosen    1 = chosen
 
(setq choice4 (atoi(get_tile "D")))  // 0 = not chosen    1 = chosen   
(setq choice5 (atoi(get_tile "E")))  // 0 = not chosen    1 = chosen
   
(setq scala(atof sscala))

(setq larghp (/ (atof slarghp) scala))
 (princ)
)

(defun c:ff1 ()
  (setq elemento1 (car (entsel "Seleziona la linea interna: ")))
  (setq elemento2 (car (entsel "\nSeleziona la linea esterna: ")))
  (setq line1 (entget elemento1))
  (setq line2 (entget elemento2))

  (setq p1 (cdr (assoc 10 line1)))
  (setq p2 (cdr (assoc 11 line1)))
  (setq p1b (cdr (assoc 10 line2)))
  (setq p2b (cdr (assoc 11 line2)))
  (setq pt1 (getpoint "\nSeleziona punto di inserimento: "))

  
  (setq ang (angle p1 p2))
  (setq pg (* (atan 1.000) 4.000))
  (setq angort (+ ang (/ pg 2.0)))
  (setq pt_102 (polar pt1 angort 1.0))
  (setq ptinters (inters pt1 pt_102 p1b p2b nil))
  
;(setq larghezza (getreal "\nInserisci larghezza porta: "))
(setq larghezza 0.80)

(setvar "cmdecho" 0)

(if (not (tblsearch "LAYER" "Infissi"))(progn
(COMMAND "_LAYER" "n" "Infissi" "_COLOR" "3" "Infissi" "")
 ))

(setq vecchioosmode (getvar "osmode"))

   (setq pt1_Larghezza (polar pt1 ang larghezza))
   (setq pt2_Larghezza (polar ptinters ang larghezza))
    (command "_line" pt1_Larghezza pt2_Larghezza "")
(setq sguincio1 (entlast))
  (command "_line" pt1 ptinters "")
(setq sguincio2 (entlast))

(setq lname1 (cdr (assoc 8 (entget elemento1))))
   (command "_CHANGE" sguincio1 sguincio2 "" "PROP" "LAYER" lname1 "")

(setq puntomedio1 (ptomedio pt1 pt1_Larghezza))

(setq puntomedio2 (ptomedio ptinters pt2_Larghezza))

(command "_trim" elemento1 elemento2 sguincio1 sguincio2 "" puntomedio1 puntomedio2 "")

(setq puntomedio1q (ptomedio pt1 ptinters))
(setq puntomedio2q (ptomedio pt1_Larghezza pt2_Larghezza))

(command "_line" pt1 pt1_Larghezza "") 
(command "_change" (entlast) "" "_pr" "_layer" "Infissi" "")
(command "_line" ptinters pt2_Larghezza "") 
(command "_change" (entlast) "" "_pr" "_layer" "Infissi" "")

(command "_line" puntomedio1q puntomedio2q "")
 
(setq lineamedia (entlast))
(command "_change" (entlast) "" "_pr" "_layer" "Infissi" "")
(command "_offset" 0.025 lineamedia puntomedio1 lineamedia puntomedio2 "")
(command "_erase" lineamedia "")
 
(command "_regen")

(setvar "osmode" vecchioosmode)
 
(princ)
)
(princ)


(defun ptomedio (p1 p2)
(setq angL (angle p1 p2))
(setq distanza (distance p1 p2))
(setq puntomedio (polar p1 angL (/ distanza 2.0)))
)
(princ)

;;C:\Users\Gpp\AppData\Local\Temp    --->cartella in cui salva il file temporaneo
(defun LineDialog (/ fn fo d item f)
  (setq fo (open (setq fn (vl-filename-mktemp "" "" ".dcl")) "w"))
  (foreach x
	   (list
	     (strcat
	       "list_select : dialog { label = \"Porta e Finestra\"; 
   	  :row{     
		: boxed_column {label = \"Dati Generali\" 
              : edit_box {key = \"edt1\";label = \"Scala (1 : x) : \";edit_width = 5;value = \"100\";initial_focus = true;}
              : edit_box {key = \"edt2\";label = \"Larghezza Porta [cm] : \";edit_width = 5;value = \"95\";initial_focus = true;}
              : edit_box {key = \"edt3\";label = \"Altezza Porta [cm] : \";edit_width = 5;value = \"220\";initial_focus = true;}

spacer;spacer;
              : row {key = \"Radio1\";label = \"Punto di inserimento\";
      : radio_button {label = \"Interno\";key = \"A\";value= \"1\";}
      : radio_button {label = \"Medio\";key = \"B\";}
      : radio_button {label = \"Esterno\";key = \"C\";}
   }
   spacer;spacer;
	      
	      : row {key = \"Radio2\";label = \"Apertura\";
      : radio_button {label = \"Interno\";key = \"D\";value= \"1\";}
      : radio_button {label = \"Esterno\";key = \"E\";}
   }  
spacer;spacer;
              }//3
	      }//2
spacer;spacer;
          
 
 : button {key = \"Disegna\";label = \" Disegna \";is_default = false;is_cancel = true; width = 12;fixed_width = true;} 
 : button {key = \"Esci\";label = \" Esci \";is_default = false;is_cancel = true;width = 12;fixed_width = true;} 
 }")
	   )
    (write-line x fo)
  )
  (close fo)
  (new_dialog "list_select" (setq d (load_dialog fn)))
 
;;;;;;;;IMPOSTA ULTIMI VALORI MEMORIZZATI
  (if lista_impostazioni
    (progn
      (set_tile "textval_scala" (nth 0 lista_impostazioni))
      (set_tile "textval_base" (nth 1 lista_impostazioni))
      (set_tile "textval_altezza" (nth 2 lista_impostazioni))
      (set_tile "textval_nrFor" (nth 3 lista_impostazioni))
      (set_tile "textval_nrFvr" (nth 4 lista_impostazioni))
      (set_tile "textval_scdiam" (nth 5 lista_impostazioni))
      (set_tile "textval_altmagr" (nth 6 lista_impostazioni))
      (set_tile "textval_Fordiametro" (nth 7 lista_impostazioni))
      (set_tile "textval_Fvrdiametro" (nth 8 lista_impostazioni))
      (set_tile	"DisegnaMagrone"
		(rtos (nth 9 lista_impostazioni) 2 0)
      )
      (if (= (rtos (nth 9 lista_impostazioni) 2 0) "1")
	(progn
	  (mode_tile "textval_altmagr" 0)
	)
      )
      (set_tile	"DisegnaArmaturaraggruppata"
		(rtos (nth 10 lista_impostazioni) 2 0)
      )
					;  (set_tile "rb1" (nth 11 lista_impostazioni))
      (set_tile	"titoloautomatico"
		(rtos (nth 12 lista_impostazioni) 2 0)
      )
      (set_tile	"stampadimensionisezione"
		(rtos (nth 13 lista_impostazioni) 2 0)
      )
      (set_tile	"scalaautomatica"
		(rtos (nth 14 lista_impostazioni) 2 0)
      )
      (if (= (rtos (nth 12 lista_impostazioni) 2 0) "0")
	(progn
	  (mode_tile "titolopersonalizzato" 0)
	)
      )
      (set_tile	"titolopersonalizzato"
		(nth 15 lista_impostazioni)
      )
      (set_tile	"stampapassoferrix"
		(rtos (nth 16 lista_impostazioni) 2 0)
      )
      (set_tile	"stampapassoferriy"
		(rtos (nth 17 lista_impostazioni) 2 0)
      )
      (set_tile	"passo_staffe"
		(nth 18 lista_impostazioni)
      )
      (set_tile	"staffe_diametro"
		(nth 19 lista_impostazioni)
      )
    )
  )

  (action_tile "sts" "(textval_scala_action $value $reason)")

  (defun textval_scala_action (val why)
    (if	(or (= why 2) (= why 1))
      (set_tile "textval_scala" (nth (atoi val) NAMES))
    )
  )

  (action_tile
    "rb2"
    "(mode_tile \"textval_base\" 1)(mode_tile \"textval_altezza\" 1)(mode_tile \"textval_diametro\" 0)(mode_tile \"DisegnaMagrone\" 1)(mode_tile \"textval_altmagr\" 1)"
  )
  (action_tile
    "rb1"
    "(mode_tile \"textval_base\" 0)(mode_tile \"textval_altezza\" 0)(mode_tile \"textval_diametro\" 1)(mode_tile \"DisegnaMagrone\" 0)(disegna_magrone_attivo)"
  )

  (action_tile "DisegnaMagrone" "(m-t)")
  (defun m-t (/)
    (setq main_value $value)
    (if	(= main_value "1")
      (mode_tile "textval_altmagr" 0)
      (mode_tile "textval_altmagr" 1)
    )
    (princ)
  )

  (defun disegna_magrone_attivo	(/)
    (if	(= (get_tile "DisegnaMagrone") "1")
      (mode_tile "textval_altmagr" 0)
      (mode_tile "textval_altmagr" 1)
    )
    (princ)
  )

  (setq ddiag 0)
  (action_tile "Esci" "(setq ddiag 1)(done_dialog)")
  (action_tile
    "Disegna"
    "(setq ddiag 2)(saveVars)(done_dialog)"
  )
  (setq f (start_dialog))
  (unload_dialog d)
  (vl-file-delete fn)
  (if (= ddiag 2)
    (progn
      (disegna)
    )
  )
  (princ)
) 
 

