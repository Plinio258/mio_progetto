;Comando-;se1
;Descrizione-;Disegna l'armatura di una sezione rettangolare o circolare.

;inserire altri comandi e descrizioni inserendo /


(defun saveVars	()
;;;--- Save the input from the dialog box
  (setq SezRett (atoi (get_tile "rb1")))
  (setq SezCirc (atoi (get_tile "rb2")))
  
  (setq ssc (get_tile "textval_scala"))
  (setq sbb (get_tile "textval_base"))
  (setq saa (get_tile "textval_altezza"))
  (setq sfo (get_tile "textval_nrFor"))
  (setq sfv (get_tile "textval_nrFvr"))
  (setq sdiam (get_tile "textval_scdiam"))
  (setq saltmagr (get_tile "textval_altmagr"))
  (setq diametroferriorizzontali (get_tile "textval_Fordiametro"))
  (setq diametroferriverticali (get_tile "textval_Fvrdiametro"))

  (setq DisArm (atoi (get_tile "DisegnaMagrone")))
  (setq	raggruuppaarmature
	 (atoi (get_tile "DisegnaArmaturaraggruppata"))
  )
  (setq sezionerettangolare (atoi (get_tile "rb1")))
  (setq titoloaut (atoi (get_tile "titoloautomatico")))
  (setq	stmpdimensionisezione
	 (atoi (get_tile "stampadimensionisezione"))
  )
  (setq stampascala (atoi (get_tile "scalaautomatica")))
  (setq titolopersonal (get_tile "titolopersonalizzato"))
  (setq st_passoferrix (atoi (get_tile "stampapassoferrix")))
  (setq st_passoferriy (atoi (get_tile "stampapassoferriy")))
  (setq passostaffe (get_tile "passo_staffe"))
  (setq staffediametro (get_tile "staffe_diametro"))

  (setq bb (atof sbb))
  (setq aa (atof saa))
  (setq scala (atof ssc))
  (setq nferrioriz (atof sfo))
  (setq nferrivert (atof sfv))
  (setq scaladiametri (atof sdiam))
  (setq altezzamagrone (atof saltmagr))
  (setq diametrocirconferenza (atof(get_tile "textval_diametro")))
  (setq nrFcirc (atof(get_tile "textval_nrFcirc")))
  (setq diametrocirc (get_tile "textval_diametrocirc"))
  (setq staffespirale (atoi (get_tile "rc1")))
  (setq diametrstafspiral (get_tile "diametrostaffespirale"))
  (setq passostafspiral (get_tile "passostaffespirale"))
  (setq	stampacomputomateriali
	 (atoi (get_tile "computoferri"))
  )
 )

					;: spacer { height = 0.1; }
					;initial_focus = "Edit001" ;
					;width = 8.59;
					;fixed_width = true;

;;C:\Users\Gpp\AppData\Local\Temp    --->cartella in cui salva il file temporaneo
(defun LineDialog (/ fn fo d item f)
  (setq fo (open (setq fn (vl-filename-mktemp "" "" ".dcl")) "w"))
  (foreach x
	   (list
	     (strcat
	       "list_select : dialog { label = \"Disegna Sezione\"; 
: row {
	       : boxed_column { label = \"Tipologia Sezione\";
  : row {
 : radio_button { key = \"rb1\" ;  label = \"Rettangolare\";value = \"1\" ;  }  
 : radio_button { key = \"rb2\" ;label = \"Circolare\" ;}
  spacer;
  }}
  : boxed_column { label = \"Scala\";
  : row {
 : edit_box { label = \"Scala 1 : x " "\";"
	       "key = \"textval_scala\";edit_width = 5;value = \"50\";} 
 : popup_list { key = \"sts\";edit_width = 5;value = \"1\";}
}}
}
 spacer; 
: boxed_column { label = \"Etichetta\";
  : row { 
  : toggle {key = \"titoloautomatico\"; label = \"Sezione\" ;value = \"1\";}
  : toggle {key = \"stampadimensionisezione\"; label = \"Dimensioni\" ;value = \"1\";}
   
  : toggle {key = \"scalaautomatica\"; label = \"Scala\" ;value = \"1\";}
  : edit_box { label = \"Titolo\";key = \"titolopersonalizzato\";edit_width = 20;is_enabled = false;}
  }  
  }
 spacer;
 : row {
 : boxed_column { label = \"Geometria\";
  
  : edit_box { label = \"Base (cm) " "\";" "key = \"textval_base\";edit_width = 5;value = \"35\";} 
  : edit_box { label = \"Altezza (cm) " "\";" "key = \"textval_altezza\";edit_width = 5;value = \"65\";}
 
 
        : edit_box { label = \"Copriferro (cm) " "\";""key = \"coprifrr\";edit_width = 5;value = \"3\";}
 	       spacer;spacer; 
 : toggle {key = \"DisegnaMagrone\"; label = \"Disegna Magrone\" ;value = \"0\";}
 : edit_box { label = \"Altezza magrone (cm)" "\";"
	       "key = \"textval_altmagr\";edit_width = 5;value = \"15\";is_enabled = false;}
 } 
: boxed_column { label = \"Geometria\";
: edit_box { label = \"Diametro Sezione(cm) "	"\";""key = \"textval_diametro\";edit_width = 5;value = \"80\";is_enabled = true;}
: edit_box { label = \"Copriferro (cm) " "\";""key = \"coprifrcirc\";edit_width = 5;value = \"3\";}	       
: edit_box { label = \"Nr. Ferri "	"\";"
	       "key = \"textval_nrFcirc\";edit_width = 5;value = \"18\";}
 : edit_box { label = \"Diametro Ferri (mm)\";key = \"textval_diametrocirc\";edit_width = 5;value = \"16\";}
  : row {
 : radio_button { key = \"rc1\" ;  label = \"Staffe\" ;  }  
 : radio_button { key = \"rc2\" ;label = \"Spirale\";value = \"1\" ;}
 }
 : edit_box { label = \"Diametro (mm)\";""key = \"diametrostaffespirale\";edit_width = 5;value = \"8\";}
 : edit_box { label = \"Passo (cm)\";""key = \"passostaffespirale\";edit_width = 5;value = \"15\";}
  spacer;
  }
}
 spacer; 
 : boxed_column { label = \"Armature\";
 : row {
 : column {
 : edit_box { label = \"Nr. Ferri orizzontali "	"\";"
	       "key = \"textval_nrFor\";edit_width = 5;value = \"3\";}
 : edit_box { label = \"Diametro (mm)\";key = \"textval_Fordiametro\";edit_width = 5;value = \"16\";}
 : toggle {key = \"stampapassoferrix\"; label = \"Stampa passo armatura x\" ;value = \"1\";}
 }
 spacer;spacer;spacer;spacer;
 : column {
 : edit_box { label = \"Nr. Ferri verticali totali (>2)" "\";"
	       "key = \"textval_nrFvr\";edit_width = 5;value = \"6\";}
 : edit_box { label = \"Diametro (mm)\";key = \"textval_Fvrdiametro\";edit_width = 5;value = \"14\";}
 
 : toggle {key = \"stampapassoferriy\"; label = \"Stampa passo armatura y\" ;value = \"1\";}
 }
}
 //spacer;spacer;
: row {
: column {
 : edit_box { label = \"Passo Staffe          \";""key = \"passo_staffe\";edit_width = 5;value = \"20\";}
 : edit_box { label = \"Diametro (mm)\";key = \"staffe_diametro\";edit_width = 5;value = \"8\";}
  
 }
spacer; //spacer;spacer;
 : column {
 : toggle {key = \"DisegnaArmaturaraggruppata\"; label = \"Quota Armatura Compatta\" ;value = \"1\";}
 : edit_box { label = \"Scala diametro ferri\" ; key = \"textval_scdiam\";edit_width = 5;value = \"1.00\";}
 } }
 //spacer; 
 }

 spacer; 
: boxed_column { label = \"Computo Materiali\";
 : row { 
  : toggle {key = \"computoferri\"; label = \"Stampa Computo Ferri\" ;value = \"0\";}
}
spacer; 
}   
 
 spacer;spacer; 
 : row {fixed_width = true;alignment = centered;  
 : button {key = \"Disegna\";label = \" Disegna \";is_default = false;is_cancel = true; width = 12;fixed_width = true;} 
 : button {key = \"Esci\";label = \" Esci \";is_default = false;is_cancel = true;width = 12;fixed_width = true;} 
 }}")
	   )
    (write-line x fo)
  )
  (close fo)
  (new_dialog "list_select" (setq d (load_dialog fn)))

  (setq NAMES '("100" "50" "25" "20" "10" "5" "2" "1"))
  (start_list "sts")
  (mapcar 'add_list NAMES)
  (end_list)

  (action_tile "titoloautomatico" "(main-toggle)")
  (defun main-toggle (/)
    (setq main_value $value)
    (if	(= main_value "1")
      (mode_tile "titolopersonalizzato" 1)
      (mode_tile "titolopersonalizzato" 0)
    )
    (princ)
  )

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
	  (if (= (rtos (nth 12 lista_impostazioni) 2 0) "0")
	(progn
	  (mode_tile "titolopersonalizzato" 0)
	)
      )
	  
      (set_tile	"stampadimensionisezione"
		(rtos (nth 13 lista_impostazioni) 2 0)
      )
      (set_tile	"scalaautomatica"
		(rtos (nth 14 lista_impostazioni) 2 0)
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
	  (set_tile	"computoferri"
		(rtos (nth 20 lista_impostazioni) 2 0)
      )
	  (set_tile	"rb1"
		(rtos (nth 21 lista_impostazioni) 2 0)
      )
	  (set_tile	"rb2"
		(rtos (nth 22 lista_impostazioni) 2 0)
      )
	  
    ))

  (action_tile "sts" "(textval_scala_action $value $reason)")

  (defun textval_scala_action (val why)
    (if	(or (= why 2) (= why 1))
      (set_tile "textval_scala" (nth (atoi val) NAMES))
    )
  )

  ;|(action_tile
    "rb2"
    "(mode_tile \"textval_base\" 1)(mode_tile \"textval_altezza\" 1)(mode_tile \"textval_diametro\" 0)(mode_tile \"DisegnaMagrone\" 1)(mode_tile \"textval_altmagr\" 1)"
  )
  (action_tile
    "rb1"
    "(mode_tile \"textval_base\" 0)(mode_tile \"textval_altezza\" 0)(mode_tile \"textval_diametro\" 1)(mode_tile \"DisegnaMagrone\" 0)(disegna_magrone_attivo)"
  )|;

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

(defun c:se1 (/ *error* _blocks lst block ss space)
					;(vl-load-com)
  (LineDialog)
  (princ)
)

(defun disegna ()
  (setvar "cmdecho" 0)
  (setq	lista_impostazioni
	 (list
	   ssc		       sbb		   saa
	   sfo		       sfv		   sdiam
	   saltmagr	       diametroferriorizzontali
	   diametroferriverticali		   DisArm
	   raggruuppaarmature  sezionerettangolare titoloaut
	   stmpdimensionisezione		   stampascala
	   titolopersonal      st_passoferrix	   st_passoferriy
	   passostaffe	       staffediametro      stampacomputomateriali
	   SezRett SezCirc 
	  )
  )


  (if (not (tblsearch "LAYER" "Sezione"))
    (command "_layer" "n" "Sezione" "_color" "1" "Sezione" "")
  )

  (if (not (tblsearch "LAYER" "Staffe"))
    (command "_layer" "n" "Staffe" "_color" "3" "Staffe" "")
  )
  (if (not (tblsearch "LAYER" "Ferri"))
    (command "_layer" "n" "Ferri" "_color" "2" "Ferri" "")
  )
  (if (not (tblsearch "LAYER" "Quote"))
    (command "_layer" "n" "Quote" "_color" "2" "Quote" "")
  )
  (if (not (tblsearch "LAYER" "Testo"))
    (command "_layer" "n" "Testo" "_color" "4" "Testo" "")
  )

  (if (tblsearch "DIMSTYLE" (strcat "CARP" (rtos scala 2 0)))
    (progn
      (setq oldstyle (getvar "dimstyle"))
      (command "_dimstyle" "_r" (strcat "CARP" (rtos scala 2 0)))
      (setq flagdimstyle 1)
    )
    (progn
      (setq dimlfacoriginal (getvar "dimlfac"))
      (setvar "dimlfac" scala)
      (setq flagdimstyle 0)
    )
  )

  (setq pt1 (getpoint "\nSpecificare punto inserimento:"))

  (setq X (car pt1))
  (setq Y (cadr pt1))
  
(setq dfer (* 0.0225 (/ 100 scala) scaladiametri))
  (setq copr (/ 3.0 scala))
					;(setq ffer (* (+ 0.07 (/ (* 0.018 (- 50 scala)) 30)) scaladiametri))
  (setq ffer dfer)
					;(if (= scala 50)
					; (progn
					;(setq dfer 0.028)
					;(setq copr 0.05)
					;(setq ffer (* 0.05 scaladiametri))
					; )
					;)
;;altezza testo etichetta  
(setq altezzatesto1 0.35)
(setq altezzatesto2 0.25)
(setq TAG (strcat "NN"))
  

  (if (= sezionerettangolare 1)
  (progn
  
  (setq larghezza (/ bb scala))
  (setq altezza (/ aa scala))

 
  (setq X2 (+ X larghezza))
  (setq Y2 (+ Y altezza))
  (setq pt2 (list X2 Y2 0))

  (setq margst 0.00)
  (if (= stampascala 0)
    (setq margst 0.40)
  )
  (setq pttesto (list (/ (+ X X2) 2.0) (- (+ Y2 1.4) margst) 0))
  
  (if (= sezionerettangolare 1)
    (progn

      (if (= stmpdimensionisezione 1)
	(progn (setq stmds (strcat " " sbb " x " saa)))
	(progn (setq stmds ""))
      )

      (if (= titoloaut 1)
	(progn (setq taut (strcat "Sezione Rettangolare" stmds)))
	(progn (setq taut (strcat titolopersonal stmds)))
      )

      (if (= stampascala 1)
	(progn
	  (setq	TAG (strcat "\\pxqc;"
			    taut
			    "\\P{\\H"
			    (rtos (/ altezzatesto2 altezzatesto1) 2 6)
			    "x;Scala 1:"
			    ssc
			    "}"
		    )
	  )
	)
	(progn (setq TAG taut))
      )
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
	     (cons 10 pttesto)
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 0)
	     ;;larghezza finestra testo
	     (cons 41 10.0)
	     (cons 40 altezzatesto1)
	     (cons 44 1.0)
	     (cons 1 TAG)
	   )
  )

					;(setq Xtemp (+ X 0.01))
					;(setq Ytemp (+ Y 0.01))
					;(setq pttemp (list Xtemp Ytemp 0))


  (command "_rectang" pt1 pt2)
  (setq sezione (entlast))
  (command "_change" "_last" "" "P" "L" "Sezione" "")
					;(command "_offset" copr (entlast) pttemp "")

					;(command "_pline" (list (+ X copr) (+ Y copr) 0)(list (+ X (- larghezza copr)) (+ Y copr) 0)(list (+ X (- larghezza copr)) (+ Y (- altezza copr)) 0)(list (+ X copr) (+ Y (- altezza copr)) 0)"_CL""")
					;(command "_change" "_last" "" "P" "L" "Staffe" "")

  (setq nn X)
  (setq mm Y)
  (setq nn (+ nn (+ copr dfer)))
  (setq mm (+ mm (+ copr dfer)))
  (setq margini (+ copr dfer))
  (setq passox (/ (- larghezza (* 2 (+ copr dfer))) (- nferrioriz 1)))



					;Ferri orizzontali
  (setq index 0)
  (while (< index nferrioriz)
    (setq Xan (+ nn (* passox index)))
    (setq Yan mm)
    (setq Yan2 (+ mm (- altezza (* 2 margini))))

    (if	(= index 0)
      (progn
	(setq lineaquotaX Xan)
	(setq Yprimoferro Yan2)
      )
    )


    (setq ptan (list Xan Yan 0))
    (command "_donut" "0.00" ffer ptan "")
    (command "_change" "_last" "" "P" "L" "Ferri" "")

					;(setq ptan (list Xan (- Y copr) 0))
					;(setq Ylin (- Y (* 2.5 copr)))
					;(setq ptlin (list Xan Ylin 0))
    (if	(= raggruuppaarmature 0)
      (progn
	(command "_line"
		 (list Xan (- Y copr) 0)
		 (list Xan (- Y (* 3.5 copr)) 0)
		 ""
	)
	(command "_change" "_last" "" "P" "L" "Sezione" "")
      )
    )

    (setq ptan (list Xan Yan2 0))
    (command "_donut" "0.00" ffer ptan "")
    (command "_change" "_last" "" "P" "L" "Ferri" "")

					;(setq ptan (list Xan (+ Y2 copr) 0))
					;(setq Ylin2 (+ Y2 (* 2.5 copr)))
					;(setq ptlin2 (list Xan Ylin2 0))

    (command "_line"
	     (list Xan (+ Y2 copr) 0)
	     (list Xan (+ Y2 (* 3.5 copr)) 0)
	     ""
    )
    (command "_change" "_last" "" "P" "L" "Sezione" "")

    (setq index (1+ index))
  )
  (setq alttestoferri 0.20)
  (setq offsettestoferri 0.07)

  (if (= st_passoferrix 1)
    (progn
      (setq passo_x (strcat " / " (itoa (fix (* passox scala)))))
    )
    (progn
      (setq passo_x "")
    )
  )


  (if (= raggruuppaarmature 1)
    (progn
      (command "_line"
	       (list lineaquotaX (+ Y2 (* 3.5 copr)) 0)
	       (list Xan (+ Y2 (* 3.5 copr)) 0)
	       ""
      )
      (command "_change" "_last" "" "P" "L" "Sezione" "")
      (command "_text"
	       "g"
	       "_c"
	       (list (/ (+ lineaquotaX Xan) 2.0)
		     (+ Y2 (* 3.5 copr) offsettestoferri)
		     0
	       )
	       alttestoferri
	       0.00
	       (strcat "1+1%%c" diametroferriorizzontali passo_x)
      )
      (command "_change" "_last" "" "P" "L" "Testo" "")
    )
    (progn
      (command "_line"
	       (list lineaquotaX (- Y (* 3.5 copr)) 0)
	       (list Xan (- Y (* 3.5 copr)) 0)
	       ""
      )
      (command "_change" "_last" "" "P" "L" "Sezione" "")
      (command "_text"
	       "g"
	       "_c"
	       (list (/ (+ lineaquotaX Xan) 2.0)
		     (- Y (* 3.5 copr) alttestoferri offsettestoferri)
		     0
	       )
	       alttestoferri
	       0.00
	       (strcat (rtos nferrioriz 2 0)
		       "%%c"
		       diametroferriorizzontali
		       passo_x
	       )
      )
      (command "_change" "_last" "" "P" "L" "Testo" "")
      (command "_line"
	       (list lineaquotaX (+ Y2 (* 3.5 copr)) 0)
	       (list Xan (+ Y2 (* 3.5 copr)) 0)
	       ""
      )
      (command "_change" "_last" "" "P" "L" "Sezione" "")
      (command "_text"
	       "g"
	       "_c"
	       (list (/ (+ lineaquotaX Xan) 2.0)
		     (+ Y2 (* 3.5 copr) offsettestoferri)
		     0
	       )
	       alttestoferri
	       0.00
	       (strcat (rtos nferrioriz 2 0)
		       "%%c"
		       diametroferriorizzontali
		       passo_x
	       )
      )
      (command "_change" "_last" "" "P" "L" "Testo" "")
    )
  )
					;Ferri verticali
  
  (if (> nferrivert 2)
  (progn
  
  (setq passoy (/ (- altezza (* 2 (+ copr dfer))) (- nferrivert 1)))
  (setq index 1)
  (setq nn X)
  (setq mm Y)
  (setq nn (+ nn (+ copr dfer)))
  (setq mm (+ mm (+ copr dfer)))

  (while (< index (- nferrivert 1))
    (setq Yan (+ mm (* passoy index)))
    (setq Xan nn)
    (setq Xan2 (+ nn (- larghezza (* 2 margini))))

    (if	(= index 1)
      (progn
	(setq lineaquotaY Yan)
      )
    )

    (setq ptan (list Xan Yan 0))
    (command "_donut" "0.00" ffer ptan "")
    (command "_change" "_last" "" "P" "L" "Ferri" "")

					;(setq Xlin (- Xan (* 2.0 copr)))
					;(setq ptlin3 (list Xlin Yan 0))

					;(setq ptan (list(- X copr) Yan 0))
					;(setq Ylin (- Y (* 2.5 copr)))
					;(setq ptlin (list Xan Ylin 0))
    (if	(= raggruuppaarmature 0)
      (progn
	(command "_line"
		 (list (- X copr) Yan 0)
		 (list (- X (* 2.5 copr)) Yan 0)
		 ""
	)
	(command "_change" "_last" "" "P" "L" "Sezione" "")
      )
    )

    (setq ptan (list Xan2 Yan 0))
    (command "_donut" "0.00" ffer ptan "")
    (command "_change" "_last" "" "P" "L" "Ferri" "")

					;(setq Xlin (+ Xan2 (* 2.0 copr)))
					;(setq ptlin4 (list Xlin Yan 0))
    (command "_line"
	     (list (+ X2 copr) Yan 0)
	     (list (+ X2 (* 2.5 copr)) Yan 0)
	     ""
    )
    (command "_change" "_last" "" "P" "L" "Sezione" "")

    (setq index (1+ index))
  )
					;(command "_line" (list lineaquotaX (- Y (* 2.5 copr)) 0) (list Xan (- Y (* 2.5 copr)) 0) "")


  (if (= st_passoferriy 1)
    (progn
      (setq passo_y (strcat " / " (itoa (fix (* passoy scala)))))
    )
    (progn
      (setq passo_y "")
    )
  )
 

  (if (= raggruuppaarmature 1)
    (progn
      (command "_line"
	       (list (+ X2 (* 2.5 copr)) lineaquotaY 0)
	       (list (+ X2 (* 2.5 copr)) Yan 0)
	       ""
      )
      (command "_change" "_last" "" "P" "L" "Sezione" "")

      (command "_text"
	       "g"
	       "_c"
	       (list (+ X2 (* 2.5 copr) offsettestoferri)
		     (/ (+ lineaquotaY Yan) 2.0)
		     0
	       )
	       alttestoferri
	       270.0
	       (strcat "1+1%%c" diametroferriverticali passo_y)
      )
      (command "_change" "_last" "" "P" "L" "Testo" "")
    )
    (progn
      (command "_line"
	       (list (- X (* 2.5 copr)) lineaquotaY 0)
	       (list (- X (* 2.5 copr)) Yan 0)
	       ""
      )
      (command "_change" "_last" "" "P" "L" "Sezione" "")
      (command "_text"
	       "g"
	       "_c"
	       (list (- X (* 2.5 copr) offsettestoferri)
		     (/ (+ lineaquotaY Yan) 2.0)
		     0
	       )
	       alttestoferri
	       90.0
	       (strcat (rtos (- nferrivert 2) 2 0)
		       "%%c"
		       diametroferriverticali
		       passo_y
	       )
      )
      (command "_change" "_last" "" "P" "L" "Testo" "")

      (command "_line"
	       (list (+ X2 (* 2.5 copr)) lineaquotaY 0)
	       (list (+ X2 (* 2.5 copr)) Yan 0)
	       ""
      )
      (command "_change" "_last" "" "P" "L" "Sezione" "")
      (command "_text"
	       "g"
	       "_c"
	       (list (+ X2 (* 2.5 copr) offsettestoferri)
		     (/ (+ lineaquotaY Yan) 2.0)
		     0
	       )
	       alttestoferri
	       270.0
	       (strcat (rtos (- nferrivert 2) 2 0)
		       "%%c"
		       diametroferriverticali
		       passo_y
	       )
      )
      (command "_change" "_last" "" "P" "L" "Testo" "")
    )
  )
 )) ;fine if nferriverticali>2


  
  (setq distm 0)
  (if (= DisArm 1)
    (progn
      (setq distm (/ altezzamagrone scala))
    )
  )

  (setq Y3 (- Y 0.5 distm))
  (setq pt3 (list X Y3 0))
  (setq pt2q (list X2 Y 0))
  (command "_dimlinear" pt1 pt2q pt3)
  (command "_change" "_last" "" "P" "L" "Quote" "")

  (setq X4 (- X 0.4))
  (setq pt4 (list X4 Y 0))

  (setq pq (list X Y2 0))
  (command "_dimlinear" pt1 pq pt4)
  (command "_change" "_last" "" "P" "L" "Quote" "")


  (if (= DisArm 1)
    (progn
      (if (not (tblsearch "LAYER" "Magrone"))
	(command "_layer" "n" "Magrone" "_color" "1" "Magrone" "")
      )
      (setq Xm (+ X larghezza))
      (setq Ym (- Y (/ altezzamagrone scala)))
      (setq ptm (list Xm Ym 0))
      (command "_rectang" pt1 ptm)
      (setq sezionemagrone (entlast))
      (command "_change" "_last" "" "P" "L" "Magrone" "")

      (setq ptqm (list X Ym 0))
      (command "_dimlinear" pt1 ptqm pt4)
      (command "_change" "_last" "" "P" "L" "Quote" "")
    )
  )					;end progn/if


  (setq
    incl1 (/ 0.8 scala)
    incl2 (/ 0.3 scala)
    ingombroferro
     0.85
    leninit (/ 2.0 scala)
    lunghezzauncino
     (* (/(atof staffediametro) 10) 10.0) ;10.0
    dif	(/ 1.00 scala)
  )

  (setq	ptst (list (+ (car pt1) copr dfer (- 0.00 incl1 incl2))
		   (+ (cadr pt1) copr)
	     )
  )					;(- 0.0 dif)
  (setq	larghst	  (- larghezza copr copr)
	altezzast (- altezza copr copr)
  )

  (disegnastaffa
    ptst	 scala	      larghst	   altezzast	incl1
    incl2	 ingombroferro		   leninit	lunghezzauncino
    dif
   )
  (disegnastaffa
    (list (+ (car ptst) larghezza (/ 100.0 scala)) (cadr ptst))
    scala
    larghst
    altezzast
    incl1
    incl2
    ingombroferro
    leninit
    lunghezzauncino
    dif
  )

  (entmake
    (list
      (cons 0 "MTEXT")
      (cons 100 "AcDbEntity")
      (cons 100 "AcDbMText")
      (cons 7 "Arial")
      (cons 8 "Testo")
      (cons 71 5)
      (cons 72 5)
      (cons 73 1)
      (cons
	10
	(list (+ (car ptst) larghezza (/ 100.0 scala) (/ larghezza 2.0))
	      (+ (cadr ptst) altezza (/ 5.0 scala))
	)
      )
      (cons 11 (list 1.0 0.0 0.0))
      (cons 50 0)
      ;;larghezza finestra testo
      (cons 41 10.0)
      (cons 40 0.25)
      (cons 44 1.0)
      (cons 1
	    (strcat "Staffe %%c" staffediametro " / " passostaffe)
      )
    )
  )
 

; Computo Materiali 
(if (= stampacomputomateriali 1)
    (progn


(setq pesoacciaio 7.85)
(setq clssezione (/ (* bb aa) 10000))
(setq lunghezzastaffa  (-(*(+ bb aa lunghezzauncino 2.0)2.0)(* copr 8.0 scala)) )
(setq acciaiostaffe (/ (* (/ (atof staffediametro) 10.0) (/ (atof staffediametro) 10.0) (/ PI 4.0) lunghezzastaffa pesoacciaio (/ 100 (atof passostaffe))) 1000.0))
(setq acciaioferrior (* (/ (atof diametroferriorizzontali) 10.0) (/ (atof diametroferriorizzontali) 10.0) (/ PI 4.0) (* nferrioriz 2) pesoacciaio (/ 100.0 1000.0)))
(setq acciaioferrivr (* (/ (atof diametroferriverticali) 10.0) (/ (atof diametroferriverticali) 10.0) (/ PI 4.0) (* (- nferrivert 2) 2) pesoacciaio (/ 100.0 1000.0)))
(setq incidenzaacciaio (/ (+ acciaiostaffe acciaioferrior acciaioferrivr) clssezione))

    (entmake
    (list
      (cons 0 "MTEXT")
      (cons 100 "AcDbEntity")
      (cons 100 "AcDbMText")
      (cons 7 "Arial")
      (cons 8 "Testo")
      (cons 71 1)
      (cons 72 5)
      (cons 73 1)
      (cons 10
	(list (+ (car ptst) (* larghezza 2.0) (* 3.0(/ 100.0 scala))) (cadr pttesto))
      )
      ;(cons 11 (list 1.0 0.0 0.0))
      (cons 50 0)
      ;;larghezza finestra testo
      (cons 41 10.0)
      (cons 40 0.25)
      (cons 44 1.0)
	  ;(cons 210 (list 0.0 0.0 1.0))
      (cons 1 (strcat "\\PCOMPUTO MATERIALI\\P\\PCalcestruzzo :           " (rtos clssezione 2 4) " mc/ml\\PIncidenza Acciaio :    " (rtos incidenzaacciaio 2 4) " kg/mc"
	 ;"\\PLunghezzastaffa :   " (rtos lunghezzastaffa 2 4) 
	 "\\Pacciaio staffe :           " (rtos acciaiostaffe 2 4) 
	 "\\Pacciaio ferri or :         " (rtos acciaioferrior 2 4) 
	 "\\Pacciaio ferri vr :         " (rtos acciaioferrivr 2 4) 
	 )
      )
	  
    )
  )
  )) ;fine if stampa computo materiali
  
  ;(command "_MTEDIT" (entlast) "")
  );fine tipologia sezione rettangolare
    
    (progn
      (setq circonferenzasezione (/ diametrocirconferenza scala))
 
(entmake (list 
   (cons 0 "CIRCLE");tipo di entità creata
   (cons 8 "Sezione") ;nome del layer a cui appartiene
   (cons 10 pt1) ;centro
   (cons 40 (/ circonferenzasezione 2.0)) ;raggio
 ) )

      (entmake (list 
   (cons 0 "CIRCLE");tipo di entità creata
   (cons 8 "staffe") ;nome del layer a cui appartiene
   (cons 10 pt1) ;centro
   (cons 40 (- (/ circonferenzasezione 2.0) copr)) ;raggio
 ) )

      
      (setq spessorestaffa (/ (atof diametrocirc) 10.0 scala))
           (entmake (list 
   (cons 0 "CIRCLE");tipo di entità creata
   (cons 8 "staffe") ;nome del layer a cui appartiene
   (cons 10 pt1) ;centro
   (cons 40 (- (/ circonferenzasezione 2.0) copr spessorestaffa)) ;raggio
 ) )

      ;(setq numeroferri 18)
      (setq angcirc (* 2.0 (/ PI nrFcirc)))
 (setq index 0)

(setq distcirc (- (/ circonferenzasezione 2.0) copr spessorestaffa (/ ffer 2.0)))      
(repeat (fix nrFcirc)
  
 
  
  
(command "_donut" "0.00" ffer (list (+ (car pt1) (* distcirc (cos (+ (* index angcirc) (/ PI 2.0))))) (+ (cadr pt1) (* distcirc (sin (+ (* index angcirc) (/ PI 2.0))))) 0.0) "")
(command "_change" "_last" "" "P" "L" "Ferri" "")
  (setq index (+ index 1))
  )     

 (if (= stmpdimensionisezione 1)
	(progn (setq stmds (strcat " - Diametro " (rtos diametrocirconferenza 2 0) " cm")))
	(progn (setq stmds ""))
      )

      (if (= titoloaut 1)
	(progn (setq taut (strcat "Sezione Circolare" stmds)))
	(progn (setq taut (strcat titolopersonal stmds)))
      )

      (if (= stampascala 1)
	(progn
	  (setq	TAG (strcat "\\pxqc;" taut "\\P{\\H" (rtos (/ altezzatesto2 altezzatesto1) 2 6) "x;Scala 1:" ssc "}" )))
	(progn (setq TAG taut))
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
	     (cons 10 (list (+ X 0.0) (+ Y (/ circonferenzasezione 2.0) 1.0) 0.0))
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 0)
	     ;;larghezza finestra testo
	     (cons 41 10.0)
	     (cons 40 altezzatesto1)
	     (cons 44 1.0)
	     (cons 1 TAG)
	   )
  )

  (if (= staffespirale 1)
	(progn (setq impstr (strcat "Staffe " "%%c" diametrstafspiral "/" passostafspiral)))
	(progn (setq impstr (strcat "Spirale " "%%c" diametrstafspiral " passo " passostafspiral "\"")))
      )
	  
  (setq	TAG2 (strcat (rtos nrFcirc 2 0) "%%c" diametrocirc "\\P" impstr)) ;\"\
	;(setq staffespirale (atoi (get_tile "rc1")))
  ;(setq diametrstafspiral (get_tile "diametrostaffespirale"))
  ;(setq passostafspiral (get_tile "passostaffespirale"))
  ;"Staffe {\\fSymbol|b0|i0|c2|p18;f }8 passo 25\"\\PCerchi d'irrigidimento con elementi a croce"
     
	 
	 (entmake (list
	     (cons 0 "MTEXT")
	     (cons 100 "AcDbEntity")
	     (cons 100 "AcDbMText")
	     (cons 7 "Arial")
	     (cons 8 "Testo")
	     (cons 71 5)
	     (cons 72 5)
	     (cons 73 1)
	     (cons 10 (list (+ X (/ circonferenzasezione 2.0) 2.5) (+ Y (/ altezzatesto2 2.0)) 0.0))
	     (cons 11 (list 1.0 0.0 0.0))
	     (cons 50 0)
	     ;;larghezza finestra testo
	     (cons 41 10.0)
	     (cons 40 altezzatesto2)
	     (cons 44 1.0)
	     (cons 1 TAG2)
	   )
  )
  ;(setq Y3 (- Y 0.5 distm))
  ;(setq pt3 (list X Y3 0))
  ;(setq pt2q (list X2 Y 0))
  (command "_dimlinear" (list (- X (/ circonferenzasezione 2.0)) Y 0.0) (list (+ X (/ circonferenzasezione 2.0)) Y 0.0) (list X  (- Y (/ circonferenzasezione 2.0) 0.75) 0.0))
  (command "_change" "_last" "" "P" "L" "Quote" "")

   ; Computo Materiali 
(if (= stampacomputomateriali 1)
    (progn


(setq pesoacciaio 7.85)
(setq clssezione (/ (* diametrocirconferenza diametrocirconferenza PI) 4.0 10000.0))
;(setq lunghezzastaffa  (-(*(+ bb aa lunghezzauncino 2.0)2.0)(* copr 8.0 scala)) )
(setq acciaiostaffe 0.0) ;(/ (* (/ (atof staffediametro) 10.0) (/ (atof staffediametro) 10.0) (/ PI 4.0) lunghezzastaffa pesoacciaio (/ 100 (atof passostaffe))) 1000.0))
;(setq acciaioferrior (* (/ (atof diametroferriorizzontali) 10.0) (/ (atof diametroferriorizzontali) 10.0) (/ PI 4.0) (* nferrioriz 2) pesoacciaio (/ 100.0 1000.0)))
(setq acciaioferrivr (* (/ (atof diametrocirc) 10.0) (/ (atof diametrocirc) 10.0) (/ PI 4.0) nrFcirc pesoacciaio (/ 100.0 1000.0)))
(setq incidenzaacciaio (/ (+ acciaiostaffe acciaioferrivr) clssezione))

  (entmake
    (list
      (cons 0 "MTEXT")
      (cons 100 "AcDbEntity")
      (cons 100 "AcDbMText")
      (cons 7 "Arial")
      (cons 8 "Testo")
      (cons 71 1)
      (cons 72 5)
      (cons 73 1)
      (cons 10
	 (list (+ X (* circonferenzasezione 4.0) 2.5) (+ Y circonferenzasezione) 0.0)
      )
      ;(cons 11 (list 1.0 0.0 0.0))
      (cons 50 0)
      ;;larghezza finestra testo
      (cons 41 10.0)
      (cons 40 0.25)
      (cons 44 1.0)
	  ;(cons 210 (list 0.0 0.0 1.0))
      (cons 1 (strcat "\\PCOMPUTO MATERIALI\\P\\PCalcestruzzo :           " (rtos clssezione 2 4) " mc/ml\\PIncidenza Acciaio :    " (rtos incidenzaacciaio 2 4) " kg/mc"
	 ;"\\PLunghezzastaffa :   " (rtos lunghezzastaffa 2 4) 
	 "\\Pacciaio staffe :           " (rtos acciaiostaffe 2 4) 
	 ;"\\Pacciaio ferri or :         " (rtos acciaioferrior 2 4) 
	 "\\Pacciaio ferri vr :         " (rtos acciaioferrivr 2 4) 
	 )
      )
	  
    )
  )
  
  )) ;fine if stampa computo materiali   
	  
	  
	  
	  
	  
	  );fine tipologia sezione circolare
  
    );fine tipologia sezione
  
  (if (= flagdimstyle 1)
    (progn
      (command "_dimstyle" "_r" oldstyle)
    )
    (progn
      (setvar "dimlfac" dimlfacoriginal)
    )
  )

  (princ)
  (command "_regen")
)
(princ)


(defun disegnastaffa (ptst	   scala	larghst
		      altezzast	   incl1	incl2
		      ingombroferro		leninit
		      lunghezzauncino		dif
		      /		   luncino	anetta
		      lnetta	   list_pt	compilalista
		     )
					;(setq pt1 (getpoint "\nSpecificare punto inserimento:"))
  (setq X (car ptst))
  (setq Y (cadr ptst))


  (setq luncino (/ lunghezzauncino (cos (radianti 45.0)) scala 2.0))
					;(/ (/ 0.001 5) (sin (radianti 45.0))))

  (setq	anetta (- altezzast incl1 incl1 incl2 incl2)
	lnetta (- larghst incl1 incl1 incl2 incl2)
  )
  (setq
    list_pt
     (list
       (list (+ X leninit) Y)
       (list (+ X lnetta) Y)
       (list (+ X lnetta incl1) (+ Y incl2))
       (list (+ X lnetta incl1 incl2) (+ Y incl2 incl1))
       (list (+ X lnetta incl1 incl2) (+ Y anetta incl1 incl2))
       (list (+ X lnetta incl1) (+ Y anetta incl1 incl1 incl2))
       (list (+ X lnetta) (+ Y anetta incl1 incl1 incl2 incl2))
       (list X (+ Y anetta incl1 incl1 incl2 incl2))
       (list (- X incl1) (+ Y anetta incl1 incl1 incl2))
       (list (- X incl1 incl2) (+ Y anetta incl1 incl2))
       (list (- X incl1 incl2) (+ Y incl1 incl2))
       (list (- X incl1) (+ Y incl2))
       (list X Y)
       (list (+ X leninit) Y)
       (list (+ X leninit dif) (+ Y dif))
       (list (+ X (- lnetta dif)) (+ Y dif))
       (list (+ X (- lnetta dif) incl1) (+ Y dif incl2))
       (list (+ X (- lnetta dif) incl1 incl2)
	     (+ Y dif incl2 incl1)
       )
       (list (+ X (- lnetta dif) incl1 incl2)
	     (+ Y anetta incl1 incl2 (- 0.0 dif))
       )
       (list (+ X (- lnetta dif) incl1)
	     (+ Y anetta incl1 incl2 (- 0.0 dif) incl1)
       )
       (list (+ X (- lnetta dif))
	     (+ Y anetta incl1 incl2 (- 0.0 dif) incl1 incl2)
       )
       (list (+ X dif)
	     (+ Y anetta incl1 incl2 (- 0.0 dif) incl1 incl2)
       )
       (list (+ X dif (- 0.0 incl1))
	     (+ Y anetta incl1 incl2 (- 0.0 dif) incl1)
       )
       (list (+ X dif (- 0.0 incl1 incl2))
	     (+ Y anetta incl1 incl2 (- 0.0 dif))
       )
       (list (+ X dif (- 0.0 incl1 incl2)) (+ Y incl1 incl2 dif))
       (list (+ X dif (- 0.0 incl1)) (+ Y incl2 dif))
       (list (+ X dif) (+ Y dif))
       (list (+ X leninit dif) (+ Y dif))
       (list (+ X leninit dif luncino) (+ Y dif luncino))
       (list (+	X
		leninit
		dif
		luncino
		(- 0.0 (* dif (cos (radianti 45.0))))
	     )
	     (+ Y dif luncino (* dif (cos (radianti 45.0))))
       )
       (list
	 (+ X leninit dif (- 0.0 (/ dif (cos (radianti 45.0)))))
	 (+ Y dif)
       )
       (list (+ X dif) (+ Y dif))
       (list (+ X dif (- 0.0 incl1)) (+ Y incl2 dif))
       (list (+ X dif (- 0.0 incl1 incl2)) (+ Y incl1 incl2 dif))
       (list (+ X dif (- 0.0 incl1 incl2))
	     (+	Y
		leninit
		incl1
		incl2
		dif
		(- 0.0 (/ dif (cos (radianti 45.0))))
	     )
       )
       (list (+	X
		dif
		(- 0.0 incl1 incl2)
		luncino
		(* dif (cos (radianti 45.0)))
	     )
	     (+	Y
		leninit
		incl1
		incl2
		dif
		(- 0.0 (/ dif (cos (radianti 45.0))))
		luncino
		(* dif (cos (radianti 45.0)))
	     )
       )
       (list (+ X dif (- 0.0 incl1 incl2) luncino)
	     (+	Y
		leninit
		incl1
		incl2
		dif
		(- 0.0 (/ dif (cos (radianti 45.0))))
		luncino
		(* 2.0 dif (cos (radianti 45.0)))
	     )
       )
       (list (+ X dif (- 0.0 incl1 incl2))
	     (+ Y leninit incl1 incl2 dif)
       )
     )
  )

  (setq	polylist (list
		   '(0 . "LWPOLYLINE")
		   '(100 . "AcDbEntity")
		   '(100 . "AcDbPolyline")
					;(cons 8 "TESTLAYER") 
		   (cons 43 0)
					;(cons 62 3) colore
		   (cons 90 (length list_pt))
		   '(70 . 0)
		 )
  )

  (setq compilalista (mapcar '(lambda (coord) (cons 10 coord)) list_pt))
  (setq Polylist (append Polylist compilalista))
  (entmake PolyList)
  (command "_change" "_last" "" "P" "L" "Staffe" "")
  (princ)
)
(princ)

(defun radianti	(a)
  (* PI (/ a 180.0))
)
(princ)

