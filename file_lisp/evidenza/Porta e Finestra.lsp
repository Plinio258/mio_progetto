;Comando-;pf1
;Descrizione-;Inserisce una porta o una finestra.

;inserire altri comandi e descrizioni inserendo /
 

(defun c:pf1 ()
(LineDialog)

 
 

(princ)
)



(defun disegnaporta ()
(setvar "cmdecho" 0)

 (setq	lista_impostazioni_portafinestra
	 (list sscala slarghp saltezp riempiment))
 
  (setq elemento1 (car (entsel "\nSeleziona la linea interna: ")))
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
  

(setq larghezza larghp)

(setvar "cmdecho" 0)

(if (not (tblsearch "LAYER" "Porta"))(progn
(COMMAND "_LAYER" "n" "Porta" "_COLOR" "3" "Porta" "")
 ))
 
 (if (not (tblsearch "LAYER" "IngombroPorta"))(progn
(COMMAND "_LAYER" "n" "IngombroPorta" "_COLOR" "1" "IngombroPorta" "")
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
(setq pt_anta3 (polar pt_anta2 ang (/ 5.00 scala)))
(setq pt_anta4 (polar pt_anta3 angort (* larghezza -1.0)))

(command "_pline" pt1 pt_anta2 pt_anta3 pt_anta4 "CH")
(setq porta (entlast))
(command "_change" (entlast) "" "_pr" "_layer" "Porta" "")

(setq puntomedio3 (ptomedio pt2_Larghezza pt1_Larghezza))

(setq angarc1 (angle p1 puntomedio3))
(setq angarc2 (/ (+ angort angarc1) 2.0))
(setq pt_arc (polar pt1 angarc2 larghezza))
(command "_arc" pt_anta3 pt_arc pt1_Larghezza)
(setq ingombro (entlast))
(command "_change" (entlast) "" "_pr" "_layer" "IngombroPorta" "")
(command "_regen")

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
((= choice5 1)) 
((= choice4 1)(command "_mirror" porta ingombro "" specc1 specc2 "_y"))
)

(command "_regen")

(setq specchio1 (getstring "\nSpecchio <n>? "))
(if (OR (= specchio1 "s") (= specchio1 "S"))
(progn
(command "_mirror" porta ingombro "" puntomedio1 puntomedio2 "_y")
))

(setq puntomedioq1 (ptomedio pt1_Larghezza pt2_Larghezza))
(setq puntomedioq2 (ptomedio pt1 ptinters ))
(setq puntomedioq3 (ptomedio puntomedioq1 puntomedioq2 ))
(setq angLq (+(angle puntomedioq1 puntomedioq2) (/ pg 2.0)))
(setq puntomedioq4 (polar puntomedioq3 angLq (/ larghezza 2.0)))
(setq puntomedioq5 (polar puntomedioq3 angLq (/ larghezza -2.0)))
(command "_line" puntomedioq4 puntomedioq5 "")
(command "_CHANGE" (entlast) "" "PROP" "LAYER" "IngombroPorta" "")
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
	     (cons 10 (polar puntomedioq3 (- angLq (/ pg 2.0)) 0.15))
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 (- angLq pg))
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
	     (cons 10 (polar puntomedioq3 (+ angLq (/ pg 2.0)) 0.15))
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 (- angLq pg))
	     ;;larghezza finestra testo
	     (cons 41 larghezza)
	     (cons 40 0.20)
	     (cons 44 1.0)
	     (cons 1 saltezp)
	   )
  )

  (if (= riempiment 1)
  (progn
  (command "_HATCH" "S" porta "")
	(command "_change" (entlast) "" "P" "L" "Porta" "")
  ))
  
(command "_regen")
(princ)
)
(princ)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(defun disegnafinestra ()
(setvar "cmdecho" 0)
(setq vecchioosmode (getvar "osmode"))
(setq pg (* (atan 1.000) 4.000))

  (setq elemento1 (car (entsel "Seleziona la linea interna: ")))
  (setq elemento2 (car (entsel "\nSeleziona la linea esterna: ")))
  
  (if (not (tblsearch "LAYER" "Proiezioni"))(progn
(COMMAND "_LAYER" "n" "Proiezioni" "_COLOR" "3" "Proiezioni" "")
 ))
 
 (if (not (tblsearch "LAYER" "Finestra"))(progn
(COMMAND "_LAYER" "n" "Finestra" "_COLOR" "252" "Finestra" "")
 ))
 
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
  
  (setq larghezza larghp)
    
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
(command "_change" (entlast) "" "_pr" "_layer" "Proiezioni" "")
(command "_line" ptinters pt2_Larghezza "") 
(command "_change" (entlast) "" "_pr" "_layer" "Proiezioni" "")

(setq ptf2 (polar puntomedio1q (+ ang (/ pg 2.0)) (/ 5.00 scala 2.0)))
(setq ptf3 (polar ptf2 ang larghezza))
(setq ptf4 (polar ptf3 (- ang (/ pg 2.0)) (/ 5.00 scala)))
(setq ptf5 (polar ptf4 ang (- 0.00 larghezza)))

(command "_pline" ptf2 ptf3 ptf4 ptf5 "CH")
(setq finestra (entlast))
(command "_change" (entlast) "" "_pr" "_layer" "Finestra" "")

;(command "_line" puntomedio1q puntomedio2q "")
 
;(setq lineamedia (entlast))
;(command "_change" (entlast) "" "_pr" "_layer" "Infissi" "")
;(command "_offset" (/ 5.00 scala 2.0) lineamedia puntomedio1 lineamedia puntomedio2 "")
;(command "_erase" lineamedia "")
 
(command "_regen")

(setvar "osmode" vecchioosmode)
(if (= riempiment 1)
  (progn
  (command "_HATCH" "S" finestra "")
	(command "_change" (entlast) "" "P" "L" "Finestra" "")
  )) 
(princ)
)
(princ)

(defun saveVars ()
(setq sscala(get_tile "edt1"))  
(setq slarghp(get_tile "edt2"))
(setq saltezp(get_tile "edt3"))

(setq choiceporta (atoi(get_tile "Tp")))  // 0 = not chosen    1 = chosen   
(setq choicefinestra (atoi(get_tile "Tf")))  // 0 = not chosen    1 = chosen

(setq choice1 (atoi(get_tile "A")))  // 0 = not chosen    1 = chosen   
(setq choice2 (atoi(get_tile "B")))  // 0 = not chosen    1 = chosen
(setq choice3 (atoi(get_tile "C")))  // 0 = not chosen    1 = chosen
 
(setq choice4 (atoi(get_tile "D")))  // 0 = not chosen    1 = chosen   
(setq choice5 (atoi(get_tile "E")))  // 0 = not chosen    1 = chosen

(setq riempiment (atoi (get_tile "riempimento")))  

(setq scala(atof sscala))

(setq larghp (/ (atof slarghp) scala))
 (princ)
)

(defun ptomedio (p1 p2)
(setq angL (angle p1 p2))
(setq distanza (distance p1 p2))
(setq puntomedio (polar p1 angL (/ distanza 2.0)))
)
(princ)

;;C:\Users\Gpp\AppData\Local\Temp    --->cartella in cui salva il file temporaneo
(defun LineDialog (/ fn fo d item f ddiag)

  (setq fo (open (setq fn (vl-filename-mktemp "" "" ".dcl")) "w"))
  (foreach x
	   (list
	     (strcat
	       "list_select : dialog { //1
          label = \"Porta e Finestra \"; 
   	  spacer;spacer;
	  : row {
	key = \"Radiotipo\";
      label = \"Tipo\";
      : radio_button {label = \"Porta\";key = \"Tp\";value= \"1\";}
      : radio_button {label = \"Finestra\";key = \"Tf\";}
   }
   spacer;spacer;
	  :column{   //2   
		
		label = \"Dati Generali\";
              : edit_box {key = \"edt1\";label = \"Scala (1 : x) : \";edit_width = 5;value = \"100\";initial_focus = true;}
              : edit_box {key = \"edt2\";label = \"Larghezza [cm] : \";edit_width = 5;value = \"95\";initial_focus = true;}
              : edit_box {key = \"edt3\";label = \"Altezza [cm] : \";edit_width = 5;value = \"220\";initial_focus = true;}
			  spacer;
: toggle {key = \"riempimento\"; label = \"Sezione Piena\" ;} 
			  }
spacer;spacer;
              : row {
	key = \"Radio1\";
      label = \"Punto di inserimento\";
      : radio_button {label = \"Interno\";key = \"A\";}
      : radio_button {label = \"Medio\";key = \"B\";value= \"1\";}
      : radio_button {label = \"Esterno\";key = \"C\";}
   }
   spacer;spacer;
	      
	      : row {
	key = \"Radio2\";
      label = \"Apertura\";
      : radio_button {label = \"Interno\";key = \"D\";value= \"1\";}
      : radio_button {label = \"Esterno\";key = \"E\";}
   }
   spacer;spacer;
     
//: row {ok_cancel;}
   	: row {fixed_width = true;alignment = centered;
: ok_button {key = \"Disegna\";label = \"Disegna\";width = 8.59;is_cancel = true;}
: button {key = \"Esci\";label = \"Annulla\";width = 8.59;fixed_width = true;}
}

}//End 1
")
	   )
    (write-line x fo)
  )
   (close fo)
  (new_dialog "list_select" (setq d (load_dialog fn)))
 
 ;;;;;;;;IMPOSTA ULTIMI VALORI MEMORIZZATI
  (if lista_impostazioni_portafinestra
    (progn
      (set_tile "edt1" (nth 0 lista_impostazioni_portafinestra))
      (set_tile "edt2" (nth 1 lista_impostazioni_portafinestra))
      (set_tile "edt3" (nth 2 lista_impostazioni_portafinestra))
      (set_tile	"riempimento" (rtos (nth 3 lista_impostazioni_portafinestra) 2 0))
	  ;(set_tile "Tp" (nth 5 lista_impostazioni_portafinestra))
      ;(set_tile "Tf" (nth 6 lista_impostazioni_portafinestra))
      ;(set_tile "A" (nth 7 lista_impostazioni_portafinestra))
      ;(set_tile "B" (nth 8 lista_impostazioni_portafinestra))
      ;(set_tile "C" (nth 9 lista_impostazioni_portafinestra))
      ;(set_tile "D" (nth 10 lista_impostazioni_portafinestra))
	  ;(set_tile "E" (nth 11 lista_impostazioni_portafinestra))
      
      )
  )
  
(setq ddiag 1)
  
  (action_tile "Tf" "(attivadisattiva)")
  (defun attivadisattiva (/)
    (if	(= (get_tile "Tf") "1")
      	  (progn(mode_tile "Radio1" 1)(mode_tile "Radio2" 1))
      (progn(mode_tile "Radio1" 0)(mode_tile "Radio2" 0))
    ) 
    (princ)
  )
  
  (action_tile "Tp" "(attivadisattiva2)")
  (defun attivadisattiva2 (/)
    (if	(= (get_tile "Tp") "1")
      (progn(mode_tile "Radio1" 0)(mode_tile "Radio2" 0))
      (progn(mode_tile "Radio1" 1)(mode_tile "Radio2" 1))
          )
 (princ)
 )
  
  (action_tile "Esci" "(setq ddiag 1)(done_dialog)")
  (action_tile "Disegna""(setq ddiag 2)(saveVars)(done_dialog)")
  
  (setq f (start_dialog))
  (unload_dialog d)
  (vl-file-delete fn)
  
 (if (= ddiag 1) (progn
 (exit)
 ))
 
(if (= ddiag 2)(progn
      (cond
((= choiceporta 1)(disegnaporta)) 
((= choicefinestra 1)(disegnafinestra)) 
)
))
(princ)
)
