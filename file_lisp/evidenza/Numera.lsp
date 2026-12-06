;Comando-;numera/insn/insnp
;Descrizione-;Selezionanti dei testi, li trasforma in numeri progressivi. Funziona con testi normali, quelli multipli (mtext) e quote. Digitando "N" inserisci una nuova progressione./Inserisce numeri progressivi (per reinserire l'altezza del testo digitare (setq hss nil) , premere invio e richiamare il comando)./Come insn ma con il contatore che non parte da 1 ad ogni nuova chiamata della funzione

;inserire altri comandi e descrizioni inserendo /

;   Versione per AUTOCAD 12 o Superiore  I T A L I A N O  /  I N G L E S E
;
;
;      _________________________________________________________________
;      |                                                               |
;      |  Selezionanti dei testi, li trasforma in numeri progressivi   |
;      |                                                               |
;      |  Funziona con testi normali, quelli multipli (mtext) e quote  |
;      |                                                               |
;      ?????????????????????????????????????????????????????????????????
;
;	07-09-04	Chiede il n. dei decimali solo se il passo non ? un intero
;	26-08-10	Doppia scelta: i testi si possono creare o variare testi esistenti
;
;
;---------------------------------
;  Input Variabili ambiente
;---------------------------------
(defun MODES (a)
   (setq mlst '())
   (repeat (length a)
      (setq mlst (append mlst (list (list (car a) (getvar (car a))))))
      (setq a (cdr a))
   )
)
;-----------------------------------
;  Ripristina variabili ambiente
;-----------------------------------
(defun MODER ()
   (repeat (length mlst)
      (setvar (caar mlst) (cadar mlst))
      (setq mlst (cdr mlst))
   )
)
; ----------------------------------
; Error handler (gestione errore)
; ----------------------------------
(defun b_err (st)
  (moder)					; Ripristina variabili memorizzate
  (setq *error* olderr)				; Restore old *error* handler

;;;;  Inserire qui altre variabili di sistema o comandi da eseguire prima dell'uscita

  (princ)					; Esce senza nil
)
;----------------------------
;        Input Dati
;----------------------------
(defun INDATI ()
;
   (graphscr)
   (setvar "highlight" 1)
   (setvar "pickstyle" 1)			; Impostando a 1 questa variabile, i gruppi vengono selezionati 
;
   (modes '("OSMODE" "LIMCHECK" "CMDECHO"))
   (setvar "osmode" 0)				; Azzera osnap
   (setvar "limcheck" 0) (setvar "cmdecho" 0)
;
   (setq num (getreal "\nNumero iniziale : <1> "))
   (if num nil(setq num 1.0))			; Default 1
;
   (setq passo (getreal "\nPasso : <1> "))
   (if passo nil(setq passo 1.0))		; Default 1
;
   (if (= (fix passo) passo)			; Se "PASSO" ? un numero intero ...
     (setq dec 0)				; Il numero di decimali ? sempre 0 ....
     (progn					; ... Altrimenti chiede di specificarlo
       (setq dec (getint "\nNumero di decimali : <1> "))
       (if dec nil(setq dec 1))			; Default 1 cifra dopo la virgola
       (if (> dec 8) (setq dec 8))		; Se magg. di 8 = 8
     )
   )
;
   (if (= cosadef nil)(setq cosadef "C"))	; Imposta valore di default se lo trova nullo
   (initget "N C")				; Variabili accettate (accetta anche valore nullo)
   (prompt "\nScrive nuovi Testi [N] oppure ")
   (prompt "\nCambia Testi esitenti [C] <")(prin1 cosadef)
   (setq cosa (getkword "> "))			; Inserisce valore e lo trasforma in maiuscolo
   (if (= cosa nil)(setq cosa cosadef))		; Se input=nil usa default
   (setq cosadef cosa)				; Aggiorna default con nuovo valore (o lo conferma)
;
   (if (= cosa "N")
     (scritxt)					; Salta a sub che scrive dei nuovi testi
     (cambtxt)					; Salta a sub che cambia il valore a testi esistenti
   )
)
;
;----------------------------
;        Scrivi testi
;----------------------------
(defun scritxt ()
   (setq htestodef (getvar "TEXTSIZE"))		; Estrae l'altezza del testo
   (prompt "\nAltezza del testo <")(prin1 htestodef)(setq htesto (getreal "> ?  "))
   (if (= htesto nil)(setq htesto htestodef))	; Imposta valore default
;
(setq prefisso (getstring "\nDigitare il prefisso :"))

  (setq loop T)				; Inizializza il loop per entrare nel while
   (while loop


     (setq posiz (getpoint "\nPos. Testo ... (Invio per uscire)"))
      (if posiz
	(progn
          (setq numstr (rtos num 2 dec))	; Trasforma il numero corrente in una stringa
          (command "_text" "_mc" posiz htesto 0 (strcat prefisso numstr))	; Scrive il testo
          (setq num (+ num passo))		; Aggiorna il contatore
        )
        (setq loop nil)				; Loop = a nil per uscire dal while (Invio invece del punto)
      )
   )						; Fine di while loop
)
;
;----------------------------
;        Cambia testi
;----------------------------
(defun cambtxt ()
(setq prefisso (getstring "\nDigitare il prefisso :"))

  (setq loop T)				; Inizializza il loop per entrare nel while
   (while loop
      (prompt "\nSeleziona il testo da cambiare ... (INVIO PER FINIRE) ")
      (setq ent (entsel))			; Testo selezionato
      (if ent
	(progn
          (setq lis (entget (car ent)))		; Estrae lista testo
	  (setq old (assoc 1 lis))		; Estrae Testo corrente (OLD)
	  (setq numstr (rtos num 2 dec))	; Trasforma il numero corrente in una stringa
          (setq numstr (strcat prefisso numstr))
	  (setq new (cons 1 numstr))		; Nuovo testo (NEW)
	  (setq lis1 (subst new old lis))	; Sostituisce il nuovo al vecchio nella lista LIS
	  (entmod lis1)				; Rende operativa la modifica
          (setq num (+ num passo))		; Aggiorna il contatore
	)					; Fine di progn
	(setq loop nil)				; Loop = a nil per uscire dal while
      )						; Fine di if ent
   )						; Fine di while loop
)
;
;
;
;--------------------------------------------------
;     P R O G R A M M A     P R I N C I P A L E
;--------------------------------------------------
(defun C:NUMERA (/
		a mlst st			; In MODES e MODER per salvare e riprist. variabili
		olderr				; Gestione errori
		num numstr			; Numeri contatore (reale e stringa)
		passo				; Incremento ad ogni click
		dec				; Decimali dopo la virgola
		loop				; Flag per rimanere nel ciclo while
		ent				; Entit? (testo) selezionata
		lis lis1			; Lista testo (vecchia e nuova)
		old new				; Testo originale e nuovo testo
		)
;
   (setq olderr *error* *error* b_err)		; Richiama gestore errori
;
   (indati)					; Input dei dati
;
   (moder)					; Ripristina variabili iniziali
;
   (setq olderr *error*)			; Ripristina in caso di errore
   (princ)					; Esce senza nil
)


(defun c:insn ()
(setvar "cmdecho" 0)
(setq LayerSelezionato (getvar "CLAYER"))
(setq error_originale *error*) ;salva la funzione corrente
(if (= hss nil)(setq hss(getreal "\n Altezza del testo: ")))
(if (not (tblsearch "LAYER" "Punti Inseriti"))(progn
(COMMAND "_LAYER" "n" "Punti Inseriti" "_COLOR" "4" "Punti Inseriti" "")
 ))
(setq dec 6)
(setq i 1)
(setq loop T)				
(while loop	
(setq pt1 (getpoint (strcat "\npunto " "n." (itoa i) ":")))
(if (NULL pt1) (progn
(print (strcat "numero " (itoa (- i  1)) " punti inseriti"))
(setq *error* error_originale)
(exit)
))
(command "_layer" "_m" "Punti Inseriti" \r)
(command "_text" "_c" pt1 hss "" (itoa i) \r)
(setq i (+ i 1))	 
(setvar "CLAYER" LayerSelezionato)	
)  
(setq *error* error_originale)
(princ)
 )
(princ)

(defun c:insnp ()
(setvar "cmdecho" 0)
(setq LayerSelezionato (getvar "CLAYER"))
(setq error_originale *error*) ;salva la funzione corrente
(if (= hss nil)(setq hss(getreal "\n Altezza del testo: ")))
(if (not (tblsearch "LAYER" "Punti Inseriti"))(progn
(COMMAND "_LAYER" "n" "Punti Inseriti" "_COLOR" "4" "Punti Inseriti" "")
 ))
;(setq dec 6)
(if (= numeroprogressivocomandoinsnp nil)
(progn(setq numeroprogressivocomandoinsnp 1)))
(setq loop T)				
(while loop	
(setq pt1 (getpoint (strcat "\npunto " "n." (itoa numeroprogressivocomandoinsnp) ":")))
(if (NULL pt1) (progn
(print (strcat "numero " (itoa (- numeroprogressivocomandoinsnp  1)) " punti inseriti"))
(setq *error* error_originale)
(exit)
))
(command "_layer" "_m" "Punti Inseriti" \r)
(command "_text" "_c" pt1 hss "" (itoa numeroprogressivocomandoinsnp) \r)
(setq numeroprogressivocomandoinsnp (+ numeroprogressivocomandoinsnp 1))	 
(setvar "CLAYER" LayerSelezionato)	
)  
(setq *error* error_originale)
(princ)
 )
(princ)

