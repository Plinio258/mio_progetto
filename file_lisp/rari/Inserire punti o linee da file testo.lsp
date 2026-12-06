;|
        T2B.LSP
        Copyright (C) 2008 Claudio Piccini
        All rights reserved
        www.cg-cad.com
|;

(defun myerror (s)                  
  (if (/= s "Function cancelled")
    (princ (strcat "\nError: " s))
  )
 (ripVar)
 (princ)
)

(defun salVar ()
 (setq orto (getvar "orthomode"))
 (setq snapp (getvar "osmode"))
 (setq snm (getvar "snapmode"))
 (setq piano (getvar "clayer"))  
 (setq nomeDir (getvar "dwgprefix"))
)

(defun ripVar ()
 (command "_redraw")
 (setvar "cmdecho" 1)
 (setvar "osmode" snapp)
 (setvar "snapmode" snm)
 (setvar "orthomode" orto)
 (setvar "clayer" piano)
 (setvar "cecolor" "BYLAYER")
 (setq *error* olderr)
 (princ)
)

(defun c:th()
(setq olderr *error* *error* myerror)
 (setvar "cmdecho" 0)
 (salVar)
 (command "osnap" "_non")
 (setq nf1 (strcat nomeDir "coo.txt"))
(alert nf1)
)




(defun C:T2B (/ olderr snapp snm orto piano nomeDir 
                stringa lista nf1 f1 p1
 )
 (setq olderr *error* *error* myerror)
 (setvar "cmdecho" 0)
 (salVar)
 (command "osnap" "_non")
 (setq nf1 (strcat nomeDir "coo.txt"))
 (setq f1 (open nf1 "r")) ; apre e legge il file COO.TXT
 (setq stringa " ")
 (while (/= stringa nil)
 (command "_line")
  (setq stringa (read-line f1))
  (if (/= stringa nil)
   (progn
    (setq lista (strcat "(" stringa ")"))
    (setq lista (read lista))
    (setq p1 (list 
              (nth 0 lista) ; coord. x
              (nth 1 lista) ; coord. y
              (nth 2 lista) ; coord. z
             )
    )
    ;(command "_point" p1) ; es. inserisce n volte il blocco ALBERO
   (command p1)
   )
  )
 )
 (command "")
 (close f1)
  
 (ripVar) ; ripristina l'ambiente
)
;;;eof




(defun c:foo ( / fn fp lst l)

;|
esempio file txt
0.0,10.0,0.0
100.0,20.0,0.0
100.0,100.0,0.0
0.0,100.4,0.0
0.0,40.0,0.0
|;

  ;; Prompt the user to select a .TXT file.
  (setq fn (getfiled "Select ASCII file" "" "txt" 4))

  ;; Prompt the user for what type of entity to draw
  (initget "L P")
  (setq e (getkword "\nWhat type of entity [Line/] "))

  ;; Open the file and create an empty list
  (setq fp (open fn "r") lst '())

  ;; Iterate the file, writing each line to
  ;; the list
  (while (setq l (read-line fp))
    (setq lst (cons l lst))
  )

  ;; Close the file.
  (close fp)

  ;; Reverse the list
  (setq lst (reverse lst))

  ;; At this point, the data is stored in
  ;; a variable and the file is closed.

  ;; Turn off OSMODE
  (setvar "osmode" 0)

  ;; Draw the requested entity type  
  (cond ((eq e "L")
         ;; iterate the list and create lines
	(command "._line")
         (foreach item lst
           (command item)
         )
         (command "")
	)
         ;; --or-- 
	(t	 
         ;; Set a couple of variables
         (setvar "pdmode" 34)
         (setvar "pdsize" -1.0)

         ;; Iterate the list and draw a point
         ;; entity at each coordinate
         (foreach item lst
           (command "._point" item)
         )
	)
  )

  ;; Close quietly
  (princ)
    
)