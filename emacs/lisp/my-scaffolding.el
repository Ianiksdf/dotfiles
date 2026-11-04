;;  -*- lexical-binding: t; -*-

(defun scaffolding ()
  "Acces specific directorys"
  (interactive)
  (let ((consult-dir-default-command #'treemacs-add-project-to-workspace)
        (consult-dir-sources
         (list
          '(:name "📁 Learning"
				  :category file
				  :face consult-file
				  :items (("C++"           . "~/org-roam/learning/Lcdcom")
						  ("SQL Stuff"     . "~/org-roam/learning/Sql")
						  ("Linux"         . "~/org-roam/learning/Linux/")
						  ("Matematica "   . "~/org-roam/learning/matematica/")))

          '(:name "⚙️ Configurations"
				  :category file
				  :face consult-file
				  :items (("Emacs Config"     . "~/.config/emacs")
						  ("Neovim"           . "~/.config/nvim")))

          '(:name "⚙ Projects"
				  :category file
				  :face consult-file
				  :items (("Kwin-Script" .    "~/Documents/Projects/")
						  ("C++ Port Scanner" . "~/Documents/Port-Scanner-CPP" ))))))
    (consult-dir)))



(defun org-scaffolding ()
  "Acces specific org directorys"
  (interactive)
  (let ((consult-dir-default-command #'treemacs-add-project-to-workspace)
        (consult-dir-sources
         (list
          '(:name "📁 Learing"
				  :category file
				  :face consult-file
				  :items (("Books"           . "~/Documents/Books")
						  ("SQL Stuff"        . "~/Learning/Sql")
						  ("Cooking"         . "~/org-roam/Cooking"))))))
    (consult-dir)))

(defun change-scaffolding ()
  "Changes saved herarhic directorys"
  (interactive)
  (find-file "~/.config/emacs/lisp/my-funcs.el"))

(provide 'my-scaffolding)
;; -*- lexical-binding: t; -*-
