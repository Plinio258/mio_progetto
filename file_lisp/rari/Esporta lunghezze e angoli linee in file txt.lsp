;Comando-;LATXT
;Descrizione-;Salvare su file TXT angoli e lunghezze (in quest'ordine) di tutte le linee selezionate con una finestra di intersezione.

;inserire altri comandi e descrizioni inserendo /

;|
        LATXT.LSP * 26 Febbraio 2008
        Copyright (C) 2008 Claudio Piccini
        All rights reserved
        www.cg-cad.com
|;

(defun C:LATXT(/ olderr nf1 f1 p1 p2 s1 nEnt K KK ent l1 l2 dist ang snapp snm orto piano nomeDir)
 (setq olderr *error* *error* myerror)
 (setvar "cmdecho" 0)
  
 ;(setq nf1 (strcat nomeDir "linee.txt"))
 ;(command "osnap" "_nea")
 ;(setq p1 (getpoint  "\n Primo vertice finestra: "))
 ;(setq p2 (getcorner "\n Secondo vertice finestra: " p1))
 ;(setq s1 (ssget "_c" p1 p2))     ; intercetta con finestra "intersecante"
 
 (setq s1 (ssget))
 (if (/= s1 nil)                  ; se esiste almeno un'entita' nella finestra...
  (progn
   (setq nEnt (sslength s1))
   (initget (+ 1 4))              ; non nullo, non negativo
   (setq KK (getint "\n Valore iniziale del numero progressivo: "))
   (setq k 0)                     ; contatore entita'
   
   (setq filen
    (getfiled "Type or Select Text File Name" "" "txt" 1)
  )
  (setq f1 (open filen "w"))
   ;(setq f1 (open nf1 "w"))       ; apre il file LINEE.TXT
   (repeat nEnt
    (setq ent (entget (ssname s1 k)))
    (if (= "LINE" (cdr (assoc 0 ent)))
     (progn
      (setq l1 (assoc 10 ent))
      (setq l2 (assoc 11 ent))
      (setq p1 (cdr l1))
      (setq p2 (cdr l2))
      (setq dist (distance p1 p2))
      (setq dist (abs dist))      ; valore assoluto di dist
      (setq dist (rtos dist 2 4)) ; formatta dist con 4 cifre decimali
      (setq ang (angle p1 p2))
      (setq ang (r2g ang))        ; converte l'angolo da radianti in gradi
      (setq ang (rtos ang 2 4))   ; formatta ang con 4 cifre decimali
      (write-line (strcat (itoa KK) " | " ang " | " dist) f1)
      (setq KK (+ KK 1))          ; incrementa il numero progressivo
     )
    )
    (setq k (+ k 1))              ; aggiorna il contatore delle entita'
   )
   (close f1)                     ; chiude LINEE.TXT
  )
 )
(princ)                       ; ripristina l'ambiente
)
(princ)
;;;eof

; converte un angolo da radianti in gradi
(defun r2g (ang)
 (/ (* ang 180.0) pi)

)
 
