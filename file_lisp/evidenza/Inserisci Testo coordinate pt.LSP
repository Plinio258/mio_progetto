;Comando-;lb/lbz/lbt/lbt2/l3/cumd
;Descrizione-;Inserisce un'etichetta con il valore delle coordinate del punto cliccato (X e Y)./Inserisce un'etichetta con il valore delle coordinate del punto cliccato (X, Y e Z)./Inserisce il valore delle coordinate del punto cliccato (senza direttrice)./Inserisce il valore delle coordinate del punto cliccato (senza direttrice) specificando la scala./Inserisce le distanze parziali tra punti specificando la scala./Inserisce le distanze parziali e cumulative.

;inserire altri comandi e descrizioni inserendo /

; Automatic coordinate labeling
; Edwin Prakoso
; http://cad-notes.com
;
; Limitation
; ----------
; Will use current leader style and current units setting

(defun c:lb (/  p x y ptcoord textloc)
  (while
    (setq p (getpoint "\nSeleziona il punto: "))
    (setq textloc (getpoint "\nSeleziona il punto di inserimento dell'etichetta: "))
    (setq x (rtos (car p)))
    (setq y (rtos (cadr p)))
    (setq ptcoord (strcat x ", " y))
    (command "_LEADER" p textloc "" ptcoord "")
  )
)

(defun c:lbz (/  p x y ptcoord textloc)
  (while
    (setq p (getpoint "\nSeleziona il punto: "))
    (setq textloc (getpoint "\nSeleziona il punto di inserimento dell'etichetta: "))
    (setq x (rtos (car p)))
    (setq y (rtos (cadr p)))
    (setq z (rtos (caddr p)))
    (setq ptcoord (strcat x ", " y ", " z))
    (command "_LEADER" p textloc "" ptcoord "")
  )
)

(defun c:lbt (/  p x y ptcoord textloc)
  (while
    (setq p (getpoint "\nSeleziona il punto: "))
    (setq textloc (getpoint "\nSeleziona il punto di inserimento dell'etichetta: "))
    (setq x (rtos (car p)))
    (setq y (rtos (cadr p)))
    (setq z (rtos (caddr p)))
    ;(setq ptcoord (strcat x ", " y))
    (setq ptcoord (strcat x ", " y ", " z))
    
(setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 textloc) ;punto di inserimento
    (cons 1 ptcoord) ;testo
 ))
v1 (entmake v1)
)
(princ)
) 
(princ)

(defun c:lbt2 (/  p x y ptcoord textloc scala)
  (setq scala nil)
  (setq scala (getreal "\nInserire la scala del disegno <100>: "))
  (if   (= scala nil)  
(progn (setq scala 100.0)))
   (while
 (setq p (getpoint "\nSeleziona il punto: "))
    (setq textloc (getpoint "\nSeleziona il punto di inserimento dell'etichetta: "))
    (setq x (rtos (* (car p) (/ scala 100) 100)))
    (setq y (rtos (* (cadr p) (/ scala 100) 100)))
    (setq z (rtos (* (caddr p) (/ scala 100) 100)))
    (setq ptcoord (strcat x "; " y))
    ;(setq ptcoord (strcat x ", " y ", " z))
    
(setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 textloc) ;punto di inserimento
    (cons 1 ptcoord) ;testo
 ))
v1 (entmake v1)
)
(princ)
) 
(princ)

(defun c:l3 (/  p ptcoord textloc scala)
  (setq scala nil)
  
  (setq scala (getreal "\nInserire la scala del disegno <100>: "))
  (if   (= scala nil)  
(progn (setq scala 100.0)))
(setq origine (getpoint "\nSeleziona origine: "))
(setq xp  (car origine))  
  (setq    yp    (cadr origine))  
  (setq    zp    (caddr origine))

  (while
 (setq p (getpoint "\nSeleziona il punto: "))
    (setq textloc (getpoint "\nSeleziona il punto di inserimento dell'etichetta: "))
 (setq x (- (car p)  xp))
 (setq xp x)
 (setq yp y)
 (setq zp z)
 ;(setq x (-  (* (car p) (/ scala 100.0) 100.0) xp))

 ;(setq y (-   (* (cadr p) (/ scala 100.0) 100.0) yp))
    ;(setq z (- (* (caddr p) (/ scala 100.0) 100.0) zp))
    (setq ptcoord (strcat (rtos (* x (/ scala 100.0) 100.0))))
    ;(setq ptcoord (strcat x ", " y ", " z))
    
(setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 textloc) ;punto di inserimento
    (cons 1 ptcoord) ;testo
 ))
v1 (entmake v1)
)
(princ)
) 
(princ)

(defun c:cumd ()
(setvar "cmdecho" 0)
(setq margine1 0.50)
(setq margine2 1.00)
(setq numeridecimali 3)
(setq fattorescala 100)
  
  (graphscr)
(setq 
p1 (getpoint "\nPick start point "))

(setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 (list (car p1) (+ (cadr p1) margine1) (caddr p1))) ;punto di inserimento
    (cons 1 "0.000") ;testo
 ))
v1 (entmake v1)

  (setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 (list (car p1) (+ (cadr p1) margine2) (caddr p1))) ;punto di inserimento
    (cons 1 "0.000") ;testo
 ))
v1 (entmake v1)

(setq  
p2 (getpoint p1 "\nPick next point ")
d1 (distance p1 p2)
prdist (strcat "\nDistance: " (rtos d1))
)
 
  (setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 (list (car p2) (+ (cadr p2) margine1) (caddr p2))) ;punto di inserimento
    (cons 1 (rtos (* d1 fattorescala) 2 numeridecimali)) ;testo
 ))
v1 (entmake v1)

   (setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 (list (car p2) (+ (cadr p2) margine2) (caddr p2))) ;punto di inserimento
    (cons 1 (rtos (* d1 fattorescala) 2 numeridecimali)) ;testo
 ))
v1 (entmake v1)
  
(princ prdist)
(setq p3 (getpoint p2 "\nPick next point or RETURN if done "))
(while p3
(setq
d0 (distance p2 p3)
d1 (+ (distance p2 p3) d1)
p2 p3
prdist (strcat "\nDistance: " (rtos d0) ", Cumulative distance: " (rtos d1))
)
(princ prdist)
(setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 (list (car p2) (+ (cadr p2) margine1) (caddr p2))) ;punto di inserimento
    (cons 1 (rtos (* d0 fattorescala) 2 numeridecimali)) ;testo
 ))
v1 (entmake v1)

  (setq v1 (list 
    (cons 0 "TEXT") ;tipo di entita' creata
    ;(cons 8 "0") ; Layer
    (cons 40 0.285) ;altezza carattere
    (cons 100 "AcDbEntity") ;dichiarazione
    (cons 100 "AcDbText") ;
    (cons 10 (list (car p2) (+ (cadr p2) margine2) (caddr p2))) ;punto di inserimento
    (cons 1 (rtos (* d1 fattorescala) 2 numeridecimali)) ;testo
 ))
v1 (entmake v1)

  (setq p3 (getpoint p2 "\nPick Next Point "))
  )
(setq cumd (strcat "Cumulative distance --> " (rtos d1)))
(prompt cumd)
(princ)
)



