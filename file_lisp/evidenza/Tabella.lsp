;Comando-;TabellaNet
;Descrizione-;Inserisce  una tabella (utilizza una dll .NET).

;inserire altri comandi e descrizioni inserendo /


(defun c:TabellaNet()
(setvar "cmdecho" 0)
 
(command "netload" "C:\\Autocad\NET\\Acad.NET Progetti\\TabellaNet\\bin\\Debug\\TabellaNet.dll")
 
(TabellaNet)

(princ)
)
(princ)




