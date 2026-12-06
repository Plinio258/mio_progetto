;;seleziona una polilinea chiusa e la divide in n parti di superficie uguale, rette divisorie comunque orientate

(defun c:DIVSUP (/ ent ed n ang dir nor verts
                   proj mn mx ymin ymax area
                   i p q s target lo hi mid
                   risultato off p1 p2 base
                   xmin xmax yy)

  (vl-load-com)

  ;; Vertici della polilinea
  (defun ds-vertices (e / d out z)
    (setq d (entget e) out nil)
    (foreach z d
      (if (= (car z) 10)
        (setq out
          (append out (list (list (cadr z) (caddr z))))
        )
      )
    )
    out
  )

  ;; Proiezione del punto lungo una direzione
  (defun ds-proj (p v)
    (+ (* (car p) (car v)) (* (cadr p) (cadr v)))
  )

  ;; Intersezione del contorno con una retta:
  ;; coordinata lungo la normale = off
  (defun ds-section (off / j a b u v t1 t2 vals)
    (setq j 0 vals nil)
    (while (< j (length verts))
      (setq a (nth j verts)
            b (nth (rem (1+ j) (length verts)) verts)
            u (ds-proj a nor)
            v (ds-proj b nor))
      (if (and (/= u v)
               (or (and (<= u off) (< off v))
                   (and (<= v off) (< off u))))
        (progn
          (setq t1 (/ (- off u) (- v u)))
          (setq t2
            (+ (* (car a) (car dir))
               (* (cadr a) (cadr dir))
               (* t1
                 (+ (* (- (car b) (car a)) (car dir))
                    (* (- (cadr b) (cadr a)) (cadr dir)))))
          )
          (setq vals (cons t2 vals))
        )
      )
      (setq j (1+ j))
    )
    (vl-sort vals '<)
  )

  ;; Lunghezza totale del contorno tagliato dalla sezione
  (defun ds-length (off / vals res)
    (setq vals (ds-section off) res 0.0)
    (while (>= (length vals) 2)
      (setq res (+ res (- (cadr vals) (car vals)))
            vals (cddr vals))
    )
    res
  )

  ;; Area accumulata fino a una data proiezione.
  ;; Integra le lunghezze di sezione, suddividendo
  ;; nei valori proiettati dei vertici.
  (defun ds-area (off / cuts j a b x1 x2 l1 l2 res)
    (setq cuts (list mn off))
    (foreach p proj
      (if (and (> p mn) (< p off))
        (setq cuts (cons p cuts))
      )
    )
    (setq cuts (vl-sort cuts '<) res 0.0 j 0)
    (while (< j (1- (length cuts)))
      (setq x1 (nth j cuts)
            x2 (nth (1+ j) cuts)
            l1 (ds-length x1)
            l2 (ds-length x2))
      (setq res (+ res (* (- x2 x1) (/ (+ l1 l2) 2.0))))
      (setq j (1+ j))
    )
    res
  )

  (setq ent (car (entsel "\nSeleziona polilinea chiusa: ")))

  (cond
    ((null ent) (princ "\nNessuna selezione."))

    ((/= (cdr (assoc 0 (entget ent))) "LWPOLYLINE")
     (princ "\nSelezionare una LWPOLYLINE."))

    ((= 0 (logand 1 (cdr (assoc 70 (entget ent)))))
     (princ "\nLa polilinea deve essere chiusa."))

    (T
     (setq ed (entget ent)
           verts (ds-vertices ent))

     (if
       (vl-some
         '(lambda (z)
            (and (= (car z) 42) (> (abs (cdr z)) 1e-10)))
         ed)

       (princ "\nSono supportati solo segmenti rettilinei.")

       (progn
         (setq n (getint "\nNumero di parti uguali <2>: "))
         (if (null n) (setq n 2))

         (setq ang (getangle "\nAngolo delle rette <90>: "))
         (if (null ang) (setq ang (/ pi 2.0)))

         (if (< n 2)
           (princ "\nInserire almeno 2 parti.")

           (progn
             ;; Direzione delle rette e normale alle rette
             (setq dir (list (cos ang) (sin ang))
                   nor (list (- (sin ang)) (cos ang))
                   proj (mapcar '(lambda (p) (ds-proj p nor)) verts)
                   mn (apply 'min proj)
                   mx (apply 'max proj))

             ;; Area totale
             (setq area 0.0 i 0)
             (while (< i (length verts))
               (setq p (nth i verts)
                     q (nth (rem (1+ i) (length verts)) verts))
               (setq area
                 (+ area
                    (- (* (car p) (cadr q))
                       (* (car q) (cadr p))))
               )
               (setq i (1+ i))
             )
             (setq area (/ (abs area) 2.0))

             (if (<= area 1e-10)
               (princ "\nArea non valida.")

               (progn
                 ;; Trova gli offset delle rette
                 (setq risultato nil i 1)
                 (repeat (1- n)
                   (setq target (* area (/ (float i) n))
                         lo mn hi mx)
                   (repeat 60
                     (setq mid (/ (+ lo hi) 2.0))
                     (if (< (ds-area mid) target)
                       (setq lo mid)
                       (setq hi mid)
                     )
                   )
                   (setq risultato
                     (cons (/ (+ lo hi) 2.0) risultato))
                   (setq i (1+ i))
                 )

                 ;; Crea rette lunghe, centrate sulla figura.
                 ;; L'utente può poi rifilarle se necessario.
                 (setq xmin (apply 'min (mapcar 'car verts))
                       xmax (apply 'max (mapcar 'car verts))
                       ymin (apply 'min (mapcar 'cadr verts))
                       ymax (apply 'max (mapcar 'cadr verts))
                       off (/ (+ mn mx) 2.0)
                       base
                       (list
                         (* off (car nor))
                         (* off (cadr nor)))
                       s (* 2.0
                            (+ (abs (- xmax xmin))
                               (abs (- ymax ymin))
                               1.0)))

                 (foreach off (reverse risultato)
                   (setq base
                     (list (* off (car nor)) (* off (cadr nor))))
                   (setq p1
                     (list
                       (+ (car base) (* (- s) (car dir)))
                       (+ (cadr base) (* (- s) (cadr dir)))
                       0.0))
                   (setq p2
                     (list
                       (+ (car base) (* s (car dir)))
                       (+ (cadr base) (* s (cadr dir)))
                       0.0))
                   (entmakex
                     (list '(0 . "LINE")
                           (cons 8 (getvar "CLAYER"))
                           (cons 10 p1)
                           (cons 11 p2)))
                 )

                 (princ
                   (strcat "\nDivisione completata in "
                           (itoa n) " parti."))
               )
             )
           )
         )
       )
     )
    )
  )
  (princ)
)
