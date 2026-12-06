;Comando-;scal
;Descrizione-;Disegna una rampa di scale (N.B. La finestra di dialogo DCL viene creata tramite un file temporaneo). 

;inserire altri comandi e descrizioni inserendo /

(defun disegna()
(setvar "cmdecho" 0)
(setq pgreco (* (atan 1.000) 4.000))

(setq pt1 (getpoint "\nSpecificare punto inserimento: "))
(if (not (tblsearch "LAYER" "Cornice"))(progn
(COMMAND "_LAYER" "n" "Cornice" "_COLOR" "1" "Cornice" "")
 ))
(setq X (car pt1))
(setq Y (cadr pt1))
(setq ptin (list X Y 0))

(if (> altezza 0) (progn
(setq alzata (/ altezza nralzate)) 
))

(if (> sviluppX 0) (progn
(setq pedata (/ sviluppX (- nralzate 1.0))) 
))

(repeat nralzate
(setq Y (+ Y alzata))
(setq pt2 (list X Y 0))
(setq X (+ X pedata))
(setq pt3 (list X Y 0))
(command "_line" pt1 pt2 pt3 "")
(setq ptr pt1)
(setq pt1 pt3)
)
(command "_erase" (entlast) "")
(command "_line" ptin ptr "")
(setq lineaasse (entlast))

(if (> soletta 0) (progn
(setq pttemp (polar pt1 (* pgreco 1.5) 0.1))
(command "_offset" soletta (entlast) pttemp "")
))

(command "_change" lineaasse "" "P" "L" "Cornice" "")
(command "_linetype" "_Load" "ACAD_ISO02W100" "acad.lin" "")
(command "_change" lineaasse "" "P" "T" "ACAD_ISO02W100" "")
(command "_change" lineaasse "" "P" "S" 0.015 "")
)

(defun LineDialog (/ fn fo d item f)
(setvar "cmdecho" 0)
(setq fo (open (setq fn (vl-filename-mktemp "" "" ".dcl")) "w"))
(foreach x (list (strcat "list_select : dialog { label = \"Disegna Scala\"; spacer; 
 : edit_box { label = \"Scala 1 : x "  "\";" "key = \"edt1\";edit_width = 5;value = \"\";} 
 : edit_box { label = \"Nr. Alzate "  "\";" "key = \"edt2\";edit_width = 5;value = \"\";} 
 : edit_box { label = \"Pedata (cm) "  "\";" "key = \"edt3\";edit_width = 5;value = \"\";} 
 : edit_box { label = \"Alzata (cm) "  "\";" "key = \"edt4\";edit_width = 5;value = \"\";}
 : edit_box { label = \"Spessore soletta (cm) "  "\";" "key = \"edt7\";edit_width = 5;value = \"\";}  
 spacer;spacer;
: spacer {width = 5;}  
 spacer;: edit_box { label = \"Altezza Scala (cm)  "  "\";" "key = \"edt5\";edit_width = 5;value = \"\";}
 : row {spacer;: image_button {key = \"select_pick\";width = 3.59;height = 1.66;fixed_width = true;fixed_height = true;aspect_ratio = 1;color = -5;}
 : text {key = \"Prompt\";label = \"Seleziona altezza sullo schermo \";width = 31.09;fixed_width = true;vertical_margin = none;}}
 spacer;: edit_box { label = \"Sviluppo Scala (cm) "  "\";" "key = \"edt6\";edit_width = 5;value = \"\";}
 : row {spacer;: image_button {key = \"select_pick2\";width = 3.59;height = 1.66;fixed_width = true;fixed_height = true;aspect_ratio = 1;color = -5;}
 : text {key = \"Prompt2\";label = \"Seleziona sviluppo sullo schermo\";width = 31.09;fixed_width = true;vertical_margin = none;}}    
 spacer;spacer; 
 : row {fixed_width = true;alignment = centered;  
 : button {key = \"Disegna\";label = \" Disegna \";is_default = false;is_cancel = true; width = 12;fixed_width = true;} 
 : button {key = \"Esci\";label = \" Esci \";is_default = false;is_cancel = true;width = 12;fixed_width = true;} 
 }}")
)
(write-line x fo)
)
(close fo)
 
(setq sscala nil)
(setq snralzate nil)
(setq spedata nil)
(setq salzata nil)
(setq distanz nil)
(setq ssviluppX nil)
(setq ssoletta nil)
 
(setq Dcl_Id% (load_dialog fn))

(setq Return# 2)
(while (/= Return# 1)
(new_dialog "list_select" Dcl_Id%)

(if (not sscala)(progn
(setq moltp 100.0))
(progn
(set_tile "edt1" sscala)
(setq moltp (atof sscala))
))

(if (not snralzate)(progn
)
(progn
(set_tile "edt2" snralzate)
))

(if (not spedata)(progn
)
(progn
(set_tile "edt3" spedata)
))

(if (not salzata)(progn
)
(progn
(set_tile "edt4" salzata)
))

(if (not distanz)(progn
)
(progn
(set_tile "edt5" (rtos (* distanz moltp) 2 2))
))

(if (not sviluppX)(progn
)
(progn
(set_tile "edt6" (rtos (* sviluppX moltp) 2 2))
))

(if (not ssoletta)(progn
)
(progn
(set_tile "edt7" ssoletta)
))

(action_tile "select_pick" "(saveVars)(done_dialog 2)")
(action_tile "select_pick2" "(saveVars)(done_dialog 3)")
(action_tile "Disegna" "(saveVars)(done_dialog 1)")
(action_tile "Esci" "(done_dialog 4)")
(setq Return# (start_dialog))

(if (= Return# 2) (if (setq pin (getpoint "\nSpecificare primo punto"))
(progn
(setq pf (getpoint "\nSpecificare secondo punto"))
(princ)
(setq Xa1 (car pf))
(setq Ya1 (cadr pf))
(setq Xa0 (car pin))
(setq Ya0 (cadr pin))
(setq distanz (abs (- Ya1 Ya0))) 
);progn
);if
);if

(if (= Return# 3) (if (setq pinn (getpoint "\nSpecificare primo punto"))
(progn
(setq pff (getpoint "\nSpecificare secondo punto"))
(princ)
(setq Xa1f (car pff))
(setq Ya1f (cadr pff))
(setq Xa0f (car pinn))
(setq Ya0f (cadr pinn))
(setq sviluppX (abs (- Xa1f Xa0f))) 
);progn
);if
);if

(if (= Return# 4)
(progn
(exit)
))
);while
(unload_dialog Dcl_Id%)

(if (= Return# 1)
(disegna)
)
(princ)
)

(defun saveVars ()
(setq sscala(get_tile "edt1"))  
(setq snralzate(get_tile "edt2"))
(setq spedata(get_tile "edt3"))
(setq salzata(get_tile "edt4"))
(setq saltezza(get_tile "edt5"))
(setq ssviluppX(get_tile "edt6"))
(setq ssoletta(get_tile "edt7"))
(setq scala(atof sscala))
(setq nralzate (atoi snralzate))
(setq pedata (/ (atof spedata) scala))
(setq alzata (/ (atof salzata) scala))
(setq altezza (/ (atof saltezza) scala))
(setq sviluppX (/ (atof ssviluppX) scala))
(setq soletta (/ (atof ssoletta) scala))  
(princ)
)

(defun c:scal (/ *error* _blocks lst block ss space)
(setvar "cmdecho" 0)
(vl-load-com)
(LineDialog)
(command "_redraw")   
(princ)
)

