;Comando-;expoly
;Descrizione-;Salvare su file TXT angoli e lunghezze (in quest'ordine) di tutte le linee selezionate con una finestra di intersezione.

;inserire altri comandi e descrizioni inserendo /

;|
        LATXT.LSP * 26 Febbraio 2008
        Copyright (C) 2008 Claudio Piccini
        All rights reserved
        www.cg-cad.com
|;

(defun C:expoly(/ olderr nf1 f1 p1 p2 s1 nEnt K KK ent l1 l2 dist ang snapp snm orto piano nomeDir)
 (vl-load-com)
 (setq olderr *error* *error* myerror)
 (setvar "cmdecho" 0)
  
 (setq ss (ssget '((0 . "*POLYLINE"))))
    (setq KK (getint "\n Valore iniziale del numero progressivo: "))
    
   (setq filen
    (getfiled "Type or Select Text File Name" "" "txt" 1)
  )
  (setq f1 (open filen "w"))
   (write-line (strcat "nr.  |  area         |  lunghezza") f1) 
   (if (/= ss nil) 
    (progn
      (setq n (1- (sslength ss)))
      (while (>= n 0)
        (command "_.area" "_o" (ssname ss n))
        (setq ar (getvar "area"))
		;(setq  lungh (vla-get-length (vlax-ename->vla-object (ssname ss n))))
         (setq lungh(getvar "perimeter"))     
       
		(write-line (strcat (itoa KK) "    |  " (rtos ar 2 6) "    |  " (rtos lungh 2 6)) f1) 
              (setq KK (+ KK 1)) 
			  (setq n (1- n))
			  			  ))) 
	
   (close f1)                      
  
(princ)                      
)
(princ)
;;;eof



