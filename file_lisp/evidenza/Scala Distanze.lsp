;Comando-;scdst
;Descrizione-;Inserisce la scala distanza.

;inserire altri comandi e descrizioni inserendo /



(defun c:scdst(/ scala altezza pt1 pt2 pt3)
(setvar "cmdecho" 0)
(setq scala 200.0)
(setq altezza 0.50)
(setq pt1 (getpoint "\nSpecificare punto inserimento:"))
(setq X (car pt1))
(setq Y (cadr pt1))
(setq index 0)
(setq seq (list 0 10 20 50 100 200))



(if (not (tblsearch "LAYER" "Distanze"))(progn
(COMMAND "_LAYER" "n" "Distanze" "_COLOR" "1" "Distanze" "")
 ))
 
(repeat (- (length seq) 1)
(if (=(rem index 2) 0)
(progn
(setq unn 0.0)
(setq fdd altezza)
)
(progn
(setq unn altezza)
(setq fdd 0.0)
))

(entmakex
      (list
        (cons 0 "LWPOLYLINE")
        (cons 100 "AcDbEntity")
        (cons 100 "AcDbPolyline")
        (cons 90 4)
        (cons 70 1)
        (cons 10 (list (+ X (* (/ 100.0 scala) (nth index seq))) (- Y unn) 0.0))
        (cons 10 (list (+ X (* (/ 100.0 scala) (nth (+ index 1) seq))) (- Y unn) 0.0))
        (cons 10 (list (+ X (* (/ 100.0 scala) (nth (+ index 1) seq))) (- Y altezza unn) 0.0))
		(cons 10 (list (+ X (* (/ 100.0 scala) (nth index seq))) (- Y altezza unn) 0.0))
            )
    )
	(command "_change" "_last" "" "P" "L" "Distanze" "")
	(command "_HATCH" "S" (entlast) "")
	(command "_change" "_last" "" "P" "L" "Distanze" "")
	
	(setq meter "")
	(if (= index (- (length seq) 2))
	(progn
	(setq meter "m")
	))
	
	(entmake
(list
(cons 0 "TEXT")
(cons 100 "AcDbText") 
(cons 10 (list (- (+ X (* (/ 100.0 scala) (nth (+ index 1) seq))) 0.1) (+ Y 0.2) 0.0))
(cons 40 0.3)
(cons 1 (strcat (rtos (nth (+ index 1) seq) 2 0) meter) )
)
)
(command "_change" "_last" "" "P" "L" "Distanze" "")
	
	(entmakex
      (list
        (cons 0 "LWPOLYLINE")
        (cons 100 "AcDbEntity")
        (cons 100 "AcDbPolyline")
        (cons 90 4)
        (cons 70 1)
        (cons 10 (list (+ X (* (/ 100.0 scala) (nth index seq))) (- Y fdd) 0.0))
        (cons 10 (list (+ X (* (/ 100.0 scala) (nth (+ index 1) seq))) (- Y fdd) 0.0))
        (cons 10 (list (+ X (* (/ 100.0 scala) (nth (+ index 1) seq))) (- Y altezza fdd) 0.0))
		(cons 10 (list (+ X (* (/ 100.0 scala) (nth index seq))) (- Y altezza fdd) 0.0))
            )
    )
	(command "_change" "_last" "" "P" "L" "Distanze" "")
	
	(setq index (+ index 1))
 )
(princ)
)
(princ)

; Arguments:
; InpStr = string [STR]
; CarDlm = delimiter [STR] 1 character
; TrueFl = if nil remove dupes delimiter
;
; Examples:
; (ALE_String_ToList "aaa_vvv_hhh__yyy ___lll_" "_" T)
; ("aaa" "vvv" "hhh" "" "yyy " "" "" "lll")
;
; (ALE_String_ToList "aaa_vvv_hhh__yyy ___lll_" "_" nil)
; ("aaa" "vvv" "hhh" "yyy " "lll")

(defun ALE_String_ToList (InpStr CarDlm TrueFl / SttPos EndPos TmpLst TmpStr)
(setq
CarDlm (ascii CarDlm) SttPos 0
EndPos (vl-string-position CarDlm InpStr)
)
(while EndPos
(and
(or (/= (setq TmpStr (substr InpStr (1+ SttPos) (- EndPos SttPos)))"") 
TrueFl)
(setq TmpLst (cons TmpStr TmpLst))
)
(setq SttPos (1+ EndPos) EndPos (vl-string-position CarDlm InpStr 
SttPos))
)
(if (or (/= (setq TmpStr (substr InpStr (1+ SttPos))) "") TrueFl)
(reverse (cons TmpStr TmpLst))
(reverse TmpLst)
)
)
(princ)
