;Comando-;stt/add
;Descrizione-;Modifica un testo esistente nel risultato di una sottrazione tra due testi./Inserisce un nuovo testo risultato della somma di testi esistenti selezionati (layer e altezza del carattere presi dal primo testo selezionato).

;inserire altri comandi e descrizioni inserendo /



;; SOTTRAI Testo
(defun c:stt()
   
(setq en1 (car (entsel "\nSelect text number:" )))
(setq en2 (car (entsel "\nSelect text number:" )))
 
(setq el1 (entget en1))
(setq el2 (entget en2))

(setq v1 (atof (cdr (assoc 1 el1)))) ; this returns the value of the existing text
(setq v2 (atof (cdr (assoc 1 el2)))) ; this returns the value of the existing text
(setq a (- v1 v2)) ; add difference to old
(setq b (rtos a 2 2)) ; convert to a string
(setq el (subst (cons 1 b) (assoc 1 el1) el1)) ;update text
(entmod el)
 
(princ)
)
(princ)

;; Somma Testo
(defun c:add()
  (setq somma 0.0)
  (setq numerodecimali 3)
  (setq flag nil)
  
  (prompt "Selezionare i testi da addizionare: ")
  (setvar "nomutt" 1)
  (setq Tset (ssget '((0 . "*TEXT"))))   ;filter text in selection set
  (setvar "nomutt" 0)                   
  (setq    Setlen (sslength Tset)       ;setq number of entties in selection set, setq count(er) to 0
	   Count  0)
  
  (repeat SetLen                             ;repeat setq times
   (setq Ename (ssname Tset Count))   ;setq ename to be the "0..." entity in selection set Tset
   (setq elemento (entget Ename))
   (setq valore (cdr (assoc 1 elemento)))
   (setq somma (+ somma (atof valore)))

(if (= flag nil)
  (progn
    (setq layerP (cdr (assoc 8 elemento)))
    (setq dimtesto (cdr (assoc 40 elemento)))
    )
  )
  (setq flag "true")
    (setq Count (+ 1 Count))                  
   ); Repeat

 (setq pt1 (getpoint "\nSpecificare il punto di inserimento del 'testo risultato': ")) 

  ;(setq nelementi (sslength gruppo))   
;(setq en1 (car (entsel "\nSelect text number:" )))
;(setq en2 (car (entsel "\nSelect text number:" )))
 
;(setq el1 (entget en1))
;(setq el2 (entget en2))
;(repeat (setq index(sslength gruppo))
;(setq index(1- index))
;)
;(setq v1 (atof (cdr (assoc 1 el1)))) ; this returns the value of the existing text
;(setq v2 (atof (cdr (assoc 1 el2)))) ; this returns the value of the existing text
;(setq a (- v1 v2)) ; add difference to old
;(setq b (rtos a 2 2)) ; convert to a string
;(setq el (subst (cons 1 b) (assoc 1 el1) el1)) ;update text
;(entmod el)
 ;(alert (itoa count))
  (setq v1 (list 
    (cons 0 "MTEXT") ;tipo di entita' creata
    (cons 100 "AcDbEntity")          
    (cons 100 "AcDbMText")
    (cons 8 layerP) ; Layer
    (cons 40 dimtesto) ;altezza carattere
    (cons 10 pt1) ;punto di inserimento
    (cons 1 (rtos somma 2 numerodecimali)) ;testo
 ))
v1 (entmake v1)

;alert (rtos somma 2 2)) 
(princ)
  )
(princ)

