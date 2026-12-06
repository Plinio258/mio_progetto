;Comando-;fogli
;Descrizione-;Inserisce una porta o una finestra.

;inserire altri comandi e descrizioni inserendo /


(defun c:FF ()
(setvar "cmdecho" 0)
(LineDialog)
(action_tile "A4_btn" "(done_dialog 1)")
(action_tile "A3_btn" "(done_dialog 2)")
(action_tile "A4c_btn" "(done_dialog 3)")
(action_tile "A3c_btn" "(done_dialog 4)")

(start_list "List1")
(mapcar 'add_list '("A4" "A3" "A4 contorno"))
(end_list)

;; Gestione selezione
(setq scelta "") ; inizializza scelta
(action_tile "List1" "(setq scelta $value)")
(action_tile "accept" "(done_dialog)")


;; Avvia il dialogo
 (setq risposta (start_dialog))


;(unload_dialog dcl_id)

;; Controlla la risposta
(cond
((= scelta "0") (a4))
((= scelta "1") (a3))
((= scelta "2") (a4c))
;(T (prompt "\nDialogo annullato."))
)


;; Controlla la risposta
(cond
((= risposta 1) (a4))
((= risposta 2) (a3))
((= risposta 3) (a4c))
((= risposta 4) (a3c))
(T (prompt "\nDialogo annullato."))
)
(command "_regen")
(princ)
)
(princ)


(defun a4 ()
(setvar "cmdecho" 0)
(COMMAND "_LAYER" "n" "Cornice" "_COLOR" "1" "Cornice" "")
(setq pt1 (getpoint "\nA4 Specificare punto inserimento:"))
(setq larghezza 21.0)
(setq altezza 29.7)
(setq X (car pt1))
(setq Y (cadr pt1))
(setq X2 (+ X larghezza))
(setq Y2 (+ Y altezza))
(setq pt2 (list X2 Y2 0))
(command "_rectang" pt1 pt2)
(command "_change" "_last" "" "P" "L" "Cornice" "")
(princ)
)
(princ)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(defun a3 ()
(setvar "cmdecho" 0)
(COMMAND "_LAYER" "n" "Cornice" "_COLOR" "1" "Cornice" "")
(setq pt1 (getpoint "\nA3 Specificare punto inserimento:"))
(setq larghezza 42.0)
(setq altezza 29.7)
(setq X (car pt1))
(setq Y (cadr pt1))
(setq X2 (+ X larghezza))
(setq Y2 (+ Y altezza))
(setq pt2 (list X2 Y2 0))
(command "_rectang" pt1 pt2)
(command "_change" "_last" "" "P" "L" "Cornice" "")
(princ)
)
(princ)

;disegna un rettangolo formato a4 settando i margini
(defun a4c ()
(setvar "cmdecho" 0)
(COMMAND "_LAYER" "n" "Cornice" "_COLOR" "1" "Cornice" "")
(setq pt1 (getpoint "\nA4 Specificare punto inserimento:"))
(setq larghezza 21.0)
(setq altezza 29.7)
(setq X (car pt1))
(setq Y (cadr pt1))
(setq X2 (+ X larghezza))
(setq Y2 (+ Y altezza))
(setq pt2 (list X2 Y2 0))
(command "_rectang" pt1 pt2)
(command "_change" "_last" "" "P" "L" "Cornice" "")

(setq mar 0.5) 
(setq larghezza1 (- larghezza (* mar 2.0)))
(setq altezza1 (- altezza (* mar 2.0)))
(setq X1 (+ X mar))
(setq Y1 (+ Y mar))
(setq pt1m (list X1 Y1 0))

(setq X2m (+ X1 larghezza1))
(setq Y2m (+ Y1 altezza1))
(setq pt2m (list X2m Y2m 0))
(command "_rectang" pt1m pt2m)
(command "_change" "_last" "" "P" "L" "0" "")
(princ)
)
(princ)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;disegna un rettangolo formato a3 settando i margini
(defun a3c ()
(setvar "cmdecho" 0)
(COMMAND "_LAYER" "n" "Cornice" "_COLOR" "1" "Cornice" "")
(setq pt1 (getpoint "\nA3 Specificare punto inserimento"))
(setq mar (getreal "\n imposta margini (mm) <0.0>: ")) 
(if (= mar nil) (setq mar 0.0))
(setq mar (/ mar 5))
(setq larghezza (- 42.0 mar))
(setq altezza (- 29.7 mar))
(setq X (car pt1))
(setq Y (cadr pt1))
(setq X2 (+ X larghezza))
(setq Y2 (+ Y altezza))
(setq pt2 (list X2 Y2 0))
(command "_rectang" pt1 pt2)
(command "_change" "_last" "" "P" "L" "Cornice" "")
(princ)
)
(princ)


;;C:\Users\Gpp\AppData\Local\Temp    --->cartella in cui salva il file temporaneo
(defun LineDialog (/ fn fo d item f ddiag)

(setq fo (open (setq fn (vl-filename-mktemp "" "" ".dcl")) "w"))
(foreach x
(list
(strcat
"list_select : dialog { //1
label = \"FOGLI\"; 
spacer;spacer;
spacer;spacer;
: row {
: button {key = \"A4_btn\";label = \"A4\";}
: button {key = \"A3_btn\";label = \"A3\";}
}
spacer;spacer;
: row {
: button {key = \"A4c_btn\";label = \"A4 contorno\"; width = 15;fixed_width = true;}
: button {key = \"A3c_btn\";label = \"A3 contorno\";is_cancel = true;}
}
: row {
: button {key = \"A2_btn\";label = \"A2\"; width = 15;fixed_width = true;}
: button {key = \"A2c_btn\";label = \"A2 contorno\";is_cancel = true;}
}
: boxed_column {label = \"SELEZIONA UN FORMATO\";
: list_box {key = \"List1\";width = 30;height = 10;fixed_height = true;fixed_width = true;multiple_select = false;}
}
}//End 1
")
)
(write-line x fo)
)
(close fo)
(new_dialog "list_select" (setq d (load_dialog fn)))

(princ)
)
