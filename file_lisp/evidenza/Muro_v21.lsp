;Comando-;muro_v2
;Descrizione-;Disegna un muro di sostegno (finestra DCL temp).

;inserire altri comandi e descrizioni inserendo /

(defun c:muro_v2 ()
(LineDialog)
(princ)
)
(princ)


(defun disegna_muro ()
(setvar "cmdecho" 0)
(setq vecchio_osmode (getvar "osmode"))
(setvar "osmode" 0)
(vl-load-com)
(setq ddiag 0)


;;; VERIFICA ESISTENZA E CREAZIONE LAYER   
 (if (not (tblsearch "LAYER" "Cornice"))(progn
(COMMAND "_LAYER" "n" "Cornice" "_COLOR" "1" "Cornice" "")
 ))
 (if (not (tblsearch "LAYER" "Staffe"))(progn
(COMMAND "_LAYER" "n" "Staffe" "_COLOR" "7" "Staffe" "")
 ))
  (if (not (tblsearch "LAYER" "Quote"))(progn
(COMMAND "_LAYER" "n" "Quote" "_COLOR" "2" "Quote" "")
 ))
 (if (not (tblsearch "LAYER" "Muro"))(progn
(COMMAND "_LAYER" "n" "Muro" "_COLOR" "7" "Muro" "")
 ))
(if (not (tblsearch "LAYER" "Testo"))(progn
(COMMAND "_LAYER" "n" "Testo" "_COLOR" "4" "Testo" "")
 ))
(if (not (tblsearch "LAYER" "Terreno"))(progn
(COMMAND "_LAYER" "n" "Terreno" "_COLOR" "7" "Terreno" "")
 ))
(if (not (tblsearch "LAYER" "Retini"))(progn
(COMMAND "_LAYER" "n" "Retini" "_COLOR" "252" "Retini" "")
 ))
 
(setq pgreco (* (atan 1.000) 4.000))

(setq pt1 (getpoint "\nSpecificare punto inserimento: "))

(setq X (car pt1))
(setq Y (cadr pt1))

(setq X2 (+ X LMbase))
(setq Y2 Y)
(setq pt2 (list X2 Y2 0))

inclparamento
(if (= inclparamento 1)(progn (setq LPbase (+ (* AltParam 0.10) SPtesta LPtesta))))

(setq X3 (+ X2 LPbase))
(setq Y3 Y2)
(setq pt3 (list X3 Y3 0))

(setq X4 (+ X3 LDbase))
(setq Y4 Y3)
(setq pt4 (list X4 Y4 0))

(setq X5 X4)
(setq Y5 (+ Y4 altezzaF))
(setq pt5 (list X5 Y5 0))


(setq X6 (- X5 LDbase))
(setq Y6 Y5)
(setq pt6 (list X6 Y6 0))


(setq difftemp (- LPbase LPtesta)) 
(setq X7 (- X6 (- difftemp SPtesta)))
(setq Y7 (+ Y6 AltParam))
(setq pt7 (list X7 Y7 0))

(setq X8 (- X7 LPTesta))
(setq Y8 Y7)
(setq pt8 (list X8 Y8 0))

(setq X9 (- X8 SPtesta))
(setq Y9 (- Y8 AltParam))
(setq pt9 (list X9 Y9 0))

(setq X10 (- X9 LMbase))
(setq Y10 Y9)
(setq pt10 (list X10 Y10 0))

(setq X11 X10)
(setq Y11 (- Y10 altezzaF))
(setq pt11 (list X11 Y11 0))

;(command "_pline" pt1 pt2 pt3 pt4 pt5 pt6 pt7 pt8 pt9 pt10 "CH")
(setq punti (list pt1 pt2 pt3 pt4 pt5 pt6 pt7 pt8 pt9 pt10))
(make-polyline punti "Muro" 1) ; chiusa

(setq sezionemuro (entlast))
;(command "editpl" (entlast) "l" "0.00" "")
;(command "_change" (entlast) "" "_pr" "_layer" "Muro" "")


 
(setq distquot 0.0)
(if (> AltMagrone 0) 
(progn
(setq Xmagrone X)
(setq Ymagrone (- Y AltMagrone))
(setq pt1magrone (list Xmagrone Ymagrone 0))
(setq X2magrone X4)
(setq pt2magrone (list X2magrone Ymagrone 0))
(setq distquot AltMagrone)

(if (not (tblsearch "LAYER" "Magrone"))
(progn
(command "_layer" "n" "Magrone" "_color" "3" "Magrone" "")
))



;(command "_pline" pt1 pt1magrone pt2magrone pt4 "CH")

;(command "editpl" (entlast) "l" "0.00" "")
;(command "_change" (entlast) "" "_pr" "_layer" "Magrone" "")

(setq punti (list pt1 pt1magrone pt2magrone pt4))
(make-polyline punti "Magrone" 1) ; chiusa
(setq contornomagrone (entlast))

;;;; comando "visualizzazione porta dietro"
(command "_DRAWORDER" (entlast) "" "_ba")

(setq ptquot5 (list (+ X4 1.0) (- Y4 1.0) 0))
;NON DISEGNARE QUOTA MAGRONE
;(command "_dimlinear" pt2magrone pt4 ptquot5)
;(command "_change" "_last" "" "P" "L" "Quote" "")

;(setenv "MaxHatch" "200000")
 (setvar "HPNAME" "AR-SAND")
 (setvar "HPSCALE" 0.0035)
;(setvar "MEASUREMENT" 0)
(vl-cmdf "_HATCH" "" "" "" contornomagrone "")
;(setq hsc (* 5 (getvar "DIMSCALE")))
;(command "_HATCH")
;(command "_HATCH" "_P" "AR-SAND" "1.0" "0.01" "A" "A" "_Y" "" "S" contornomagrone "" "")
(command "_change" (entlast) "" "_pr" "_layer" "Magrone" "")
))

(setq Yquot (- Y distquot 0.8))
(setq ptquot (list X Yquot 0))
 
(command "_dimlinear" pt1 pt2 ptquot)
(command "_change" "_last" "" "P" "L" "Quote" "")
(command "_dimlinear" pt2 pt3 ptquot)
(command "_change" "_last" "" "P" "L" "Quote" "")
(command "_dimlinear" pt3 pt4 ptquot)
(command "_change" "_last" "" "P" "L" "Quote" "")

(setq ptquot2 (list X (- (cadr ptquot) 0.6) 0))
(command "_dimlinear" pt1 pt4 ptquot2)
(command "_change" "_last" "" "P" "L" "Quote" "")

(setq ptquot3 (list (+ X4 1.0) Y4 0))
(command "_dimlinear" pt4 pt5 ptquot3)
(command "_change" "_last" "" "P" "L" "Quote" "")
(setq ptquot4 (list (+ X4 1.0) (+ Y5 1.0) 0))
(command "_dimlinear" pt9 pt8 ptquot4)
(command "_change" "_last" "" "P" "L" "Quote" "")

(setq ptquot5 (list (+ X7 0.0) (+ Y8 0.7) 0))
(command "_dimlinear" pt7 pt8 ptquot5)
(command "_change" "_last" "" "P" "L" "Quote" "")

(if (> SPtesta 0)
(progn
 (command "_dimlinear" pt8 pt9 ptquot5)
(command "_change" "_last" "" "P" "L" "Quote" "")
))

(if (< (+ SPtesta LPtesta) LPbase)
(progn
(if (/= SPtesta 0)
(progn
 (command "_dimlinear" pt6 pt7 ptquot5)
(command "_change" "_last" "" "P" "L" "Quote" "")
))))


(if (= terreno_retro 0)
(progn 
;; CUNEO TERRENO MONTE
(setq anglPtmonte (* pgreco (/ Pendtmonte 180.0)))
 (setq pendenza_ter_mon (- pgreco anglPtmonte))
 (setq pt_101 (polar pt8 pendenza_ter_mon 0.1))
 ;(command "_line" pt8 pt_101 "")
 ;(setq linea3 (entlast))

;(setq pendenza_scavo (+ (/ pgreco 2.0) (atan (/ 1.0 Pendscavo))))
;(setq pendenza_scavo (+ (/ pgreco 2.0)))

;inclscavo
(if (= inclscavo 1) (progn (setq pendenza_scavo (+ (/ pgreco 2.0)))
  )
  (progn (setq pendenza_scavo (+ (/ pgreco 2.0) (atan (/ 1.0 Pendscavo))))
  )
)
 
(cond
        ((= Choice1 1)(if (> AltMagrone 0) 
(progn (setq pt_102 (polar pt1magrone pendenza_scavo 0.1))
(setq pt_102b pt1magrone)
)
(progn (setq pt_102 (polar pt1 pendenza_scavo 0.1))
(setq pt_102b pt1)
)
)
)
        ((= Choice2 1)(setq pt_102 (polar pt1 pendenza_scavo 0.1))
(setq pt_102b pt1)
)
        ((= Choice3 1)(setq pt_102 (polar pt10 pendenza_scavo 0.1))
(setq pt_102b pt10)
)
)


(setq ptintersterreno (inters pt8 pt_101 pt_102b pt_102 nil))
;(command "_pline" pt_102b pt10 pt9 pt8 ptintersterreno "CH")

(setq punti (list pt_102b pt10 pt9 pt8 ptintersterreno))
(make-polyline punti "Terreno" 1) ; chiusa

(setq terrenomonte (entlast))
;(command "_change" "_last" "" "P" "L" "Terreno" "")


(command "_DRAWORDER" (entlast) "" "_ba")
(setvar "HPNAME" "GRAVEL")
(setvar "HPSCALE" 0.045)
(vl-cmdf "_HATCH" "" "" "" terrenomonte "")
(command "_change" "_last" "" "P" "L" "Retini" "")

)) 'chiusura if terreno_retro


;;   DISEGNA ESECUTIVI 
(if (= DisArm 1)
(progn 

(if (not (tblsearch "LAYER" "Sezione Muro Armature"))(progn
(COMMAND "_LAYER" "n" "Sezione Muro Armature" "_COLOR" "1" "Sezione Muro Armature" "")
 ))

(if (not (tblsearch "LAYER" "Ferri"))(progn
(COMMAND "_LAYER" "n" "Ferri" "_COLOR" "7" "Ferri" "")
 ))
 
 (if (not (tblsearch "LAYER" "QuotaFerri"))(progn
(COMMAND "_LAYER" "n" "QuotaFerri" "_COLOR" "4" "QuotaFerri" "")
 ))

(setq ddcopy (* 4.0 (/ 100 scala)))
(setq trasl (+ LMbase LPbase LDbase ddcopy))
(setq deltacopy (list (+ X4 trasl) Y4 0 ))
(command "_copy" sezionemuro "" pt4 deltacopy)
(command "_change" "_last" "" "P" "L" "Sezione Muro Armature" "")

(setq Xf1  (+ X Copriferro trasl))
(setq Yf1 (+ Y Copriferro))
(setq ptf1 (list Xf1 Yf1 0))
(setvar "cmdecho" 0)
(setq Yf2 (- Y10 Copriferro))
(setq ptf2 (list Xf1 Yf2 0))
(setq Xf3  (+ (- X5 Copriferro) trasl))
(setq ptf3 (list Xf3 Yf2 0))
(setq ptf4 (list Xf3 Yf1 0))

;(command "_pline" ptf1 ptf2 ptf3 ptf4 "")
(setq punti (list ptf1 ptf2 ptf3 ptf4))
(make-polyline punti "Ferri" 0)  
(setq ferfondsup (entlast))
;(command "editpl" (entlast) "l" "0.00" "")
;(command "_change" (entlast) "" "_pr" "_layer" "Ferri" "")

(setq pm1 (list (car ptf1) (- (cadr ptf1) altezzaF (/ 55.0 scala)) 0.0))
(setq pm1b (list (car ptf1) (- (cadr ptf1) altezzaF (/ 55.0 scala) 0.2 (* 0.1 2)) 0.0))

(command "_copy" ferfondsup "" ptf1 pm1)

(quotaferri scala ptf1 ptf2 ptf1 pm1)
(quotaferri scala ptf2 ptf3 ptf1 pm1b)
(quotaferri scala ptf3 ptf4 ptf1 pm1)

(setq puntomedio1 (ptomedio ptf2 ptf3))
(setq alttestoferri 0.25)

(setq cifredecimali "2")

(setq punti (list ptf2 ptf1 ptf4 ptf3))
(make-polyline punti "Ferri" 0)  

;(command "_pline" ptf2 ptf1 ptf4 ptf3 "")
(setq ferfondinf (entlast))
;(command "editpl" (entlast) "l" "0.00" "")
;(command "_change" (entlast) "" "_pr" "_layer" "Ferri" "")

(setq pm2 (list (car ptf1) (- (cadr ptf1) (* altezzaF 2.0) (/ 75.0 scala)) 0.0))

(command "_copy" ferfondinf "" ptf1 pm2)

(quotaferri scala ptf2 ptf1 ptf1 pm2)
(quotaferri scala ptf1 ptf4 ptf1 pm2)
(quotaferri scala ptf4 ptf3 ptf1 pm2)


;TESTO ARMATURE FONDAZIONE
;;altezza testo etichetta  
(setq altezza_testo1 0.22)
(setq larghezza_finestra_testo (- (car ptf3) (car ptf2)))
(setq puntom1 (ptomedio ptf2 ptf4))
(setq ytxt (+ (/ (- (+ (cadr pm1) (- (cadr ptf3) (cadr ptf1))) (cadr pm2)) 2.0) (cadr pm2)))
(setq punto_txt1 (list (car puntom1) ytxt  0.0))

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
      (cons 10 punto_txt1)
      (cons 11 (list 1.0 0.0 0.0))
      (cons 50 0)
      ;;larghezza finestra testo
      (cons 41 larghezza_finestra_testo)
      (cons 40 altezza_testo1)
      (cons 44 1.0)
      (cons 1
	    (strcat "1 + 1 %%c" diametro_ferri_fondazione " /" passo_ferri_fondazione)
      )
    )
  )


;; piegatura ferri ferticali
(setq piegaturaferrovert (/ 50.0 scala))

(setq Xf9  (+ X9 Copriferro trasl))
(setq ptf9 (list Xf9 Y9 0))
(setq Xf8  (+ X8 Copriferro trasl))
(setq Yf8 (- Y8 copriferro))
(setq ptf8 (list Xf8 Yf8 0))
(setq ptfinters2 (inters ptf8 ptf9 ptf1 ptf4 nil))

(setq Xf7  (+ (- X7 Copriferro) trasl))
(setq ptf7 (list Xf7 Yf8 0))
(setq Xf2p  (+ (car ptfinters2) piegaturaferrovert))
(setq ptf2p (list Xf2p Yf1 0))

(setq punti (list ptf2p ptfinters2 ptf8 ptf7))
(make-polyline punti "Ferri" 0) 

;(command "_pline" ptf2p ptfinters2 ptf8 ptf7 "")
(setq fervertsn (entlast))
;(command "editpl" (entlast) "l" "0.00" "")
;(command "_change" (entlast) "" "_pr" "_layer" "Ferri" "")

(setq pm3 (list (+(car ptfinters2) LDbase LPbase SPtesta (/ 75.0 scala))  (cadr ptfinters2)  0.0))
(command "_copy" fervertsn "" ptfinters2 (list (+(car ptfinters2) LDbase LPbase SPtesta (/ 75.0 scala))  (cadr ptfinters2)  0.0))

(quotaferri scala ptf2p ptfinters2 ptfinters2 pm3)
(quotaferri scala ptfinters2 ptf8 ptfinters2 pm3)
(quotaferri scala ptf8 ptf7 ptfinters2 pm3)

(setq Xf6  (+ (- X6 Copriferro) trasl))
(setq ptf6 (list Xf6 Y6 0))
(setq ptfinters3 (inters ptf7 ptf6 ptf1 ptf4 nil))
(setq Xf3p  (- (car ptfinters3) piegaturaferrovert))
(setq ptf3p (list Xf3p Yf1 0))

(setq punti (list ptf3p ptfinters3 ptf7 ptf8))
(make-polyline punti "Ferri" 0) 

;(command "_pline" ptf3p ptfinters3 ptf7 ptf8 "")
(setq fervertdx (entlast))
;(command "editpl" (entlast) "l" "0.00" "")
;(command "_change" (entlast) "" "_pr" "_layer" "Ferri" "")

(setq pm4 (list (+(car ptfinters2) LDbase LPbase SPtesta piegaturaferrovert (/ 95.0 scala))  (cadr ptfinters2)  0.0))
(command "_copy" fervertdx "" ptfinters2 pm4)

(quotaferri scala ptf3p ptfinters3 ptfinters2 pm4)
(quotaferri scala ptfinters3 ptf7 ptfinters2 pm4)
(quotaferri scala ptf7 ptf8 ptfinters2 pm4)

(setq ffer (* 0.1 scdiam))
(setq Xff1  (+ Xf1 (/ ffer 2.0)))
(setq Yff1  (- Yf2 (/ ffer 2.0)))
(setq ptff1 (list Xff1 Yff1 0))
(setq Xff2  (- Xf3 (/ ffer 2.0)))
(setq ptff2 (list Xff2 Yff1 0))
(setq Yffn  (+ Yf1 (/ ffer 2.0)))
(setq nferrioriz (/ (distance ptff1 ptff2) (/ passoferrifond scala)))
(setq nferrioriz (fix (+ nferrioriz 1)))
(setq passox (/ (distance ptff1 ptff2) nferrioriz))
(setq index 0)
(while (< index (+ nferrioriz 1))
(setq Xan (+ Xff1 (* passox index)))
(setq ptan (list Xan Yff1 0))
(command "_donut" "0.00" ffer ptan "")
(command "_change" "_last" "" "P" "L" "Ferri" "")
(setq ptan (list Xan Yffn 0))
(command "_donut" "0.00" ffer ptan "")
(command "_change" "_last" "" "P" "L" "Ferri" "")
(setq index (1+ index))
)

(setq distf (max (distance ptf8 ptf9) (distance ptf6 ptf7)))
(setq distf (+ (- distf ffer) copriferro))
(setq nferrivert (/ distf (/ passoferriparam scala)))
(setq nferrivert (fix (+ nferrivert 1)))
(setq passoy (/ (+ (- Yf8 Y9) copriferro) nferrivert))
(setq passoxy1 (/ (- Xf8 Xf9) nferrivert))
(setq passoxy2 (/ (- Xf7 Xf6) nferrivert))

(setq index 0)
(while (< index nferrivert)
(setq Yan1 (- (- Yf8 (/ ffer 2.0)) (* passoy index)))
(setq ptan1 (list (- (+ Xf8 (/ ffer 2.0)) (* passoxy1 index)) Yan1 0))
(command "_donut" "0.00" ffer ptan1 "")
(command "_change" "_last" "" "P" "L" "Ferri" "")

(setq Yan2 (- (- Yf8 (/ ffer 2.0)) (* passoy index)))
(setq ptan2 (list (- (- Xf7 (/ ffer 2.0)) (* passoxy2 index)) Yan2 0))
(command "_donut" "0.00" ffer ptan2 "")
(command "_change" "_last" "" "P" "L" "Ferri" "")

(setq index (1+ index))
)
)
)

(command "_regen")
(Intestazione)
(setvar "osmode" vecchio_osmode)
(princ "\nMuro disegnato.")
(princ)
)
(princ)


(defun Intestazione ()
(if (= DisArm 1)
(progn
(setq xttesttemp Xf3)
)
(progn
(setq xttesttemp X4)
)
)
(setq pttesto (list (/ (+ X xttesttemp) 2.0) (+ Y7 3.0) 0))
(setq altezzaparammt (vl-string-subst "," "." (rtos(* (/ AltParam 100.0) scala) 2 2)))
(setq TAG (strcat "\\pxqc;Muro H = " altezzaparammt " m \\P{\\H0.71429x;Scala 1:" sscala "}" ))
(entmake (list
(cons 0 "MTEXT")
(cons 100 "AcDbEntity")
(cons 100 "AcDbMText")
(cons 7 "LEROY")
(cons 8 "Testo")
(cons 71 5)
(cons 72 5)
(cons 73 1)
(cons 10 pttesto)
(cons 11 (list 1.0 0.0 0.0))
(cons 50 0)
;;larghezza finestra testo
(cons 41 5.0)
(cons 40 0.35)
(cons 44 1.0)
(cons 1 TAG)
))

(redraw)
(princ)
)
(princ)

(defun quotaferri (scala ppp1 ppp2 pm1 pm2)
		;(setvar "cmdecho" 0)
		(setq oldstyle (getvar "DIMSTYLE"))
 (setq dimstynm "TextFerri")
		(setvar "DIMBLK" "_NONE")
		(setvar "DIMADEC" 0)
		(setvar "DIMALT" 0)
		(setvar "DIMALTD" 2)
		(setvar "DIMALTF" 0.30)
		(setvar "DIMALTRND" 0.00)
		(setvar "DIMALTTD" 2)
		(setvar "DIMALTTZ" 0)
		(setvar "DIMALTU" 2)
		(setvar "DIMALTZ" 0)
		(setvar "DIMASZ" 0.0)
		(setvar "DIMATFIT" 3)
		(setvar "DIMAUNIT" 0)
		(setvar "DIMAZIN" 0)
		(setvar "DIMBLK1" ".")
		(setvar "DIMBLK2" ".")
		(setvar "DIMCEN" 0.03)
		(setvar "DIMCLRD" 256)
		(setvar "DIMCLRE" 256)
		(setvar "DIMCLRT" 4)
		(setvar "DIMDEC" 0)
		(setvar "DIMDLE" 0.00)
		(setvar "DIMDLI" 0.375)
		(setvar "DIMDSEP" ".")
		(setvar "DIMEXE" 0.0)
		(setvar "DIMEXO" 0.0)
		(setvar "DIMFRAC" 0)
		(setvar "DIMGAP" 0.10)
		(setvar "DIMJUST" 0)
			;(setvar "DIMLDRBLK" ".")
		(setvar "DIMLFAC" scala)
		(setvar "DIMLIM" 0)
		(setvar "DIMLUNIT" 2)
		(setvar "DIMLWD" -2)
		(setvar "DIMLWE" -2)
		
		(setvar "DIMRND" 0.00)
		(setvar "DIMSAH" 0)
			;(setvar "DIMSCALE" txtsf)
		(setvar "DIMSD1" 1)
		(setvar "DIMSD2" 1)
		(setvar "DIMSE1" 1)
		(setvar "DIMSE2" 1)
		(setvar "DIMSOXD" 0)
		(setvar "DIMTAD" 1)
		(setvar "DIMTDEC" 2)
		(setvar "DIMTFAC" 0.80)
		(setvar "DIMTIH" 0)
		(setvar "DIMTIX" 0)
		(setvar "DIMTM" 0.00)
		(setvar "DIMTMOVE" 2)
		(setvar "DIMTOFL" 1)
		(setvar "DIMTOH" 0)
		(setvar "DIMTOL" 0)
		(setvar "DIMTOLJ" 1)
		(setvar "DIMTP" 0.00)
		(setvar "DIMTSZ" 0.00)
		(setvar "DIMTVP" 1.20)
		(setvar "DIMTXT" 0.20)
			;(setvar "DIMTXSTY" "DIM")
		(setvar "DIMTZIN" 0)
		(setvar "DIMUPT" 0)
		(setvar "DIMZIN" 0)
	

	(command "_dimstyle" "sa" dimstynm)
	(if (= (getvar "cmdactive") 1) (command "S"))		

	(command "_dimaligned" ppp1 ppp2 ppp1)
	(command "_change" (entlast) "" "_pr" "_layer" "QuotaFerri" "")
	(command "_move" (entlast) "" pm1 pm2)
	
	(command "_dimstyle" "r" oldstyle)
)
(princ) 


(defun ptomedio (p1 p2)
(setq angL (angle p1 p2))
(setq distanza (distance p1 p2))
(setq puntomedio (polar p1 angL (/ distanza 2.0)))
)
(princ)


(defun popolaCombo (key lista)
(start_list key)
(foreach item lista
(add_list item)
)
(end_list)
)
(princ)


;;C:\Users\Gpp\AppData\Local\Temp    --->cartella in cui salva il file temporaneo


(defun LineDialog (/ fn fo d item f ddiag)

(setq larghezza_componenti "5.5")

(setq fo (open (setq fn (vl-filename-mktemp "" "" ".dcl")) "w"))
  (foreach x
	   (list
	     (strcat
	       "list_select : dialog { //1
label = \"Disegna Muro di Sostegno - v1\";            

: boxed_column {
: row {: column { width = 10; spacer;
: text { label = \"Scala (1 : x) [Selezionare Stile di Quota]\"; }
}
: popup_list { key = \"ComboBox_Scala\"; edit_width = 5;}
}

: row {: column { width = 10; spacer;
: text { label = \"Altezza Fondazione (cm)\"; }
}
: edit_box { edit_width = 5; key = \"textval_altezzaF\";}
}

: row {: column { width = 17;spacer;
: text { label = \"Lunghezza Mensola Fondazione (cm)\"; }
}
: edit_box { edit_width = 5; key = \"textval_LMbase\";}
}

: row {: column { width = 17; spacer;
: text { label = \"Lunghezza Punta Fondazione (cm)\"; }
}
: edit_box { edit_width = 5; key = \"textval_LDbase\";}
}

: row {: column { width = 17; spacer;
: text { label = \"Larghezza Paramento in Testa (cm)\"; }
}
: edit_box { edit_width = 5; key = \"textval_LPtesta\";}
}

: row {: column { width = 25; spacer;
: text { label = \"Larghezza Paramento alla Base (cm)\"; }
: toggle {key = \"inclinazioneparamento\";alignment = right;label = \" Battuta al 10%\";value = \"1\";}
}
: edit_box { edit_width = 5; key = \"textval_LPbase\"; is_enabled = false;}
}

: row {: column { width = 17; spacer;
: text { label = \"Scostamento Paramento in Testa (cm)\";}}
: edit_box { edit_width = 5; key = \"textval_SPtesta\";}}
: row {: column { width = 17; spacer;
: text { label = \"Altezza Paramento (cm)\";}}
: edit_box { edit_width = 5; key = \"textval_AltParam\";}}
: row {: column { width = 17; spacer;: text { label = \"Altezza Magrone (cm)\";}}: edit_box { edit_width = 5; key = \"textval_AltMagr\";}}

: boxed_column {label = \"Terreno retro\"; fixed_width = true;
: row {: column { width = 17;
: toggle {key = \"disegnaterrenoretro\";alignment = right;label = \" Senza Terreno Retro\";value = \"0\";}
: text { label = \"Pendenza Terreno Monte (Gradi)\"; }
}
: edit_box { edit_width = 5; key = \"textval_pendtmonte\";}
}

: row {: column { width = 17; spacer;
: text { label = \"Pendenza Scavo a tergo muro (1 : x)\"; }
: toggle {key = \"inclinazionescavo\"; label = \" Scavo verticale\";value = \"0\";}
}
: edit_box { edit_width = 5; key = \"textval_pendscavo\";} 
}
spacer;
: row { key = \"Radio1\";         
: radio_button {key = \"A\"; label = \"Dal magrone\";}
: radio_button {key = \"B\"; label = \"Tra magrone e cls\";}
: radio_button {key = \"C\"; label = \"Da Mensola\";value = \"1\";}}
}
: boxed_column {label = \"Armature\"; fixed_width = true;
: row {  : toggle {key = \"DisegnaArmature\"; label = \"Disegna Armature\"; value = \"1\";}}
: row {fixed_width = true;  : column { width = 34; : text { label = \"Copriferro (cm)\";}}
  : column { width = 5;  : edit_box { key = \"textval_copriferro\"; edit_width = 5;}}}
: row {  : column { width = 34; : text { label = \"Ferri Paramento:  Passo (cm)\";}}
: column { width = 5;  : edit_box { key = \"textval_passo_ferri_paramento\"; edit_width = 5;}}
: column { width = 1; : text { label = \" Ø\";}}
: column { width = 5;  : popup_list { key = \"ComboBox_diametro_vert_paramento\";edit_width = 5;}}}
: row {: column { width = 34; : text { label = \"Passo Ferri Ripartitori Paramento (cm)\"; } }
  : column { width = 5;  : edit_box { key = \"textval_nrFvr\";edit_width = 5; } }
  : column { width = 1; : text { label = \" Ø\"; } }
  : column { width = 5;  : popup_list { key = \"ComboBox_diametro_rip_paramento\"; edit_width = 5; } }
}
: row {
  : column { width = 34; : text { label = \"Passo Ferri Fondazione (cm)\"; } }
  : column { width = 5;  : edit_box { key = \"textval_passo_ferri_fondazione\"; edit_width = 5;} }
: column { width = 1; : text { label = \" Ø\"; } }
  : column { width = 5;  : popup_list { key = \"ComboBox_diametro_ferri_fondazione\"; edit_width = 5; } }
}
: row {
  : column { width = 34; : text { label = \"Passo Ferri Ripartitori Fondazione (cm)\"; } }
  : column { width = 5;  : edit_box { key = \"textval_pfrf\";edit_width = 5; } }
  : column { width = 1; : text { label = \" Ø\"; } }
  : column { width = 5;  : popup_list { key = \"ComboBox_diametro_rip_fondazione\";edit_width = 5;}}}
: row {fixed_width = true;
  : column { width = 34; : text { label = \"Fattore di Rappresentazione Diametri\"; } }
  : column {: edit_box { key = \"textval_scdiam\";edit_width = 5;}}}
}
spacer;			 
}
spacer;					 
: row {fixed_width = true; alignment = centered;  
: button {key = \"Disegna\"; label = \" Disegna \"; is_default = false; is_cancel = true; width = 12; fixed_width = true;}
: button {key = \"Esci\"; label = \" Esci \"; is_default = false; is_cancel = true; width = 12; fixed_width = true;}
}
spacer;
}//End 1
")
)
(write-line x fo)
)
(close fo)
(new_dialog "list_select" (setq d (load_dialog fn)))
  
(setq ddiag 1)

 ;; Popolamento combo
(setq lista_diametri '("8" "10" "12" "14" "16" "18" "20" "22"))
(popolaCombo "ComboBox_diametro_vert_paramento" lista_diametri)
(popolaCombo "ComboBox_diametro_rip_paramento" lista_diametri)
(popolaCombo "ComboBox_diametro_ferri_fondazione" lista_diametri)
(popolaCombo "ComboBox_diametro_rip_fondazione" lista_diametri)

;; Imposta valore di default (indice, parte da 0)
(set_tile "ComboBox_diametro_vert_paramento" "3")
(set_tile "ComboBox_diametro_rip_paramento" "1")
(set_tile "ComboBox_diametro_ferri_fondazione" "3")
(set_tile "ComboBox_diametro_rip_fondazione" "1")

(setq lista_scala '("20" "25" "50" "100" "200"))
(popolaCombo "ComboBox_Scala" lista_scala)
;; Imposta valore di default (indice, parte da 0)
(set_tile "ComboBox_Scala" "2")

(set_tile "textval_scdiam" "1.00")
(set_tile "textval_pendscavo" "3")

(set_tile "textval_altezzaF" "30")
(set_tile "textval_LMbase" "120")
(set_tile "textval_LDbase" "30")
(set_tile "textval_LPbase" "95")
(set_tile "textval_LPtesta" "30")
(set_tile "textval_SPtesta" "0")
(set_tile "textval_AltParam" "300")
(set_tile "textval_AltMagr" "10")
(set_tile "textval_pendtmonte" "10.0")

(set_tile "textval_copriferro" "4.0")
(set_tile "textval_pfrf" "20")
(set_tile "textval_nrFvr" "20")
(set_tile "textval_passo_ferri_paramento" "20")
(set_tile "textval_passo_ferri_fondazione" "20")
  
(action_tile "Tf" "(attivadisattiva)")
(defun attivadisattiva (/)
(if (= (get_tile "Tf") "1")
(progn(mode_tile "Radio1" 1)(mode_tile "Radio2" 1))
(progn(mode_tile "Radio1" 0)(mode_tile "Radio2" 0))
) 
(princ)
)
  
(action_tile "Tp" "(attivadisattiva2)")
(defun attivadisattiva2 (/)
(if (= (get_tile "Tp") "1")
(progn(mode_tile "Radio1" 0)(mode_tile "Radio2" 0))
(progn(mode_tile "Radio1" 1)(mode_tile "Radio2" 1))
)
(princ)
)

(action_tile "inclinazioneparamento" "(i-p)")
(defun i-p (/)
(setq main_value $value)
(if (= main_value "1")
(mode_tile "textval_LPbase" 1)
(mode_tile "textval_LPbase" 0)
)
(princ)
)

(action_tile "inclinazionescavo" "(i_s)")
(defun i_s (/)
(setq main_value2 $value)
(if (= main_value2 "1")
(mode_tile "textval_pendscavo" 1)
(mode_tile "textval_pendscavo" 0)
)
(princ)
)

(action_tile "disegnaterrenoretro" "(i_ter)")
(defun i_ter (/)
  (setq main_value2 $value)
  (if (= main_value2 "1")
    (progn
      (mode_tile "textval_pendscavo" 1)
      (mode_tile "textval_pendtmonte" 1)
(mode_tile "inclinazionescavo" 1)
(mode_tile "Radio1" 1)
    )
    (progn
      (mode_tile "textval_pendscavo" 0)
      (mode_tile "textval_pendtmonte" 0)
(mode_tile "inclinazionescavo" 0)
(mode_tile "Radio1" 0)
    )
  )
  (princ)
)
  
(action_tile "Esci" "(setq ddiag 1)(done_dialog)")
(action_tile "Disegna""(setq ddiag 2)(saveVars)(done_dialog)")
  
(setq f (start_dialog))
(unload_dialog d)
(vl-file-delete fn)


  
(if (= ddiag 1) (progn (exit)))
 
(if (= ddiag 2)(progn (disegna_muro)))

(princ)
)
(princ)



(defun saveVars ()
(setvar "cmdecho" 0)
  ;;;--- Save the input from the dialog box
//(setq sscala(get_tile "textval_scala"))

//(setq idx (atoi (get_tile "ComboBox_Scala")))
//(setq val (nth idx lista_diametri))
//(setq sscala(get_tile "ComboBox_Scala"))

(setq idx (atoi (get_tile "ComboBox_Scala")))
(setq sscala (nth idx lista_scala))

(setq ssaltezzaF(get_tile "textval_altezzaF"))
(setq sAltParam(get_tile "textval_AltParam"))
(setq sLMbase(get_tile "textval_LMbase"))
(setq sLDbase(get_tile "textval_LDbase"))
(setq inclparamento(atoi(get_tile "inclinazioneparamento")))  // 0 = not chosen    1 = chosen
(setq terreno_retro(atoi(get_tile "disegnaterrenoretro")))  // 0 = not chosen    1 = chosen
(setq sLPbase(get_tile "textval_LPbase"))
(setq sLPtesta(get_tile "textval_LPtesta"))
(setq sSPtesta(get_tile "textval_SPtesta"))  
(setq sAltMagrone(get_tile "textval_AltMagr"))
(setq sPendtmonte(get_tile "textval_pendtmonte"))
(setq sPendscavo(get_tile "textval_pendscavo"))
(setq sCopriferro(get_tile "textval_copriferro"))
(setq passo_ferri_fondazione(get_tile "textval_passo_ferri_fondazione"))

(setq idx (atoi (get_tile "ComboBox_diametro_ferri_fondazione")))
(setq diametro_ferri_fondazione (nth idx lista_diametri))

(setq inclscavo(atoi(get_tile "inclinazionescavo")))  // 0 = not chosen    1 = chosen

(setq choice1(atoi(get_tile "A")))  // 0 = not chosen    1 = chosen   
  (setq choice2(atoi(get_tile "B")))  // 0 = not chosen    1 = chosen
  (setq choice3(atoi(get_tile "C")))  // 0 = not chosen    1 = chosen
 
(setq DisArm(atoi(get_tile "DisegnaArmature")))  // 0 = not chosen    1 = chosen
(setq snferrifond(get_tile "textval_pfrf"))
(setq snferriparament(get_tile "textval_nrFvr"))
(setq sscdiam(get_tile "textval_scdiam"))

(setq scala(atof sscala))

(setq altezzaF (/ (atof ssaltezzaF) scala))
(setq LMbase (/ (atof sLMbase) scala))
(setq LDbase (/ (atof sLDbase) scala))
(setq LPbase (/ (atof sLPbase) scala))
(setq LPtesta (/ (atof sLPtesta) scala))
(setq SPtesta (/ (atof sSPtesta) scala))
(setq AltParam (/ (atof sAltParam) scala))
(setq AltMagrone (/ (atof sAltMagrone) scala))
(setq Pendtmonte (atof sPendtmonte))
(setq Pendscavo (atof sPendscavo))
(setq Copriferro (/ (atof sCopriferro) scala))
(setq passoferrifond (atof snferrifond))
(setq passoferriparam (atof snferriparament))
(setq scdiam (atof sscdiam))
(princ)
)
(princ)



(defun make-polyline (pts layer chiusa / ent flag)
  (if (and pts (listp pts))
    (progn
      (setq flag (if (= chiusa 1) 1 0)) ; normalizza valore

      (setq ent
        (entmake
          (append
            (list
              '(0 . "LWPOLYLINE")
              '(100 . "AcDbEntity")
              (cons 8 layer)              ; layer
              '(100 . "AcDbPolyline")
              (cons 90 (length pts))      ; numero vertici
              (cons 70 flag)              ; 1=chiusa, 0=aperta
            )
            (apply 'append
              (mapcar
                '(lambda (p)
                   (list (cons 10 p))
                 )
                pts
              )
            )
          )
        )
      )
      ent
    )
    (prompt "\nErrore: lista punti non valida.")
  )
(princ)
)
(princ)
