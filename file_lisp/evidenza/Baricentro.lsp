;Comando-;baricentro
;Descrizione-;Calcola il baricentro di una polilinea e lo evidenzia con una croce.

;inserire altri comandi e descrizioni inserendo /

(defun c:Baricentro(/ ss copia ent obj-centroid)
(vl-load-com)
(setvar "cmdecho" 0)
(setq ss (car (entsel "\nSeleziona la polilinea alla quale calcolare il baricentro: ")))

(if (not (tblsearch "LAYER" "Baricentro"))(progn
(COMMAND "_LAYER" "n" "Baricentro" "_COLOR" "1" "Baricentro" "")))

(command "._copy" ss "" (list 0.0 0.0 0.0) (list 0.0 0.0 0.0))
(setq copia (entlast))

(setq olayer (getvar "CLAYER"))
(setvar "CLAYER" "Baricentro")

(command "._region" copia "")

(setq ent (entlast))
(setq obj (vlax-ename->vla-object ent))
   	(setq obj-centroid (vlax-get obj 'centroid))
   	(setq croce 3.0)
	(command "_line" (list (car obj-centroid) (-(cadr obj-centroid)croce) 0) (list (car obj-centroid) (+(cadr obj-centroid)croce) 0) "")
	(command "_line" (list (-(car obj-centroid)croce) (cadr obj-centroid) 0) (list (+(car obj-centroid)croce) (cadr obj-centroid)  0) "")
(command "_erase" ent "")

(setvar "CLAYER" olayer)
(princ)
)
(princ)

