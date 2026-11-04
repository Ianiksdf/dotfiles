(use-package lsp-java
  :ensure t
  ;; CORECTAT: Acum pornește LSP-ul atât pe modul clasic, cât și pe cel modern cu Tree-Sitter
  :hook ((java-mode . lsp-deferred)
         (java-ts-mode . lsp-deferred))
  :bind (:map lsp-mode-map
              ("s-l g y" . lsp-java-type-hierarchy)
              ("s-1" . lsp-execute-code-action)
              ("s-l t m" . dap-java-run-test-method)
              ("s-l t c" . dap-java-run-test-class)
              ("s-l t d" . dap-java-debug-test-method))
  :custom
  (tab-width 4)
  :init
  ;; Optimizări pentru mașina virtuală Java (Management de memorie eficient)
  (setq lsp-java-vmargs (list
                        "-XX:+UseG1GC"
                        "-XX:+UseStringDeduplication"))
  ;; Meniuri descriptive pentru scurtăturile de tastă (necesită pachetul which-key)
  (which-key-add-key-based-replacements
    "s-l g y" "type hierarchy"
    "s-l t" "tests"
    "s-l t t" "run all tests"
    "s-l t m" "run test method"
    "s-l t d" "debug test method")

  :config
  (setq c-basic-offset 4
        ;; Caută un fișier numit eclipse-formatter.xml în folderul tău .emacs.d pentru stilul de cod
        lsp-java-format-settings-url (concat "file://" (file-truename (locate-user-emacs-file "eclipse-formatter.xml"))))

  ;; Descarcă o versiune stabilă și specifică de Eclipse JDTLS
  (setq lsp-java-jdt-download-url "https://download.eclipse.org/jdtls/milestones/1.58.0/jdt-language-server-1.58.0-202604151538.tar.gz")

  ;; Sugestii automate inteligente pentru librăriile de teste (Mockito și Hamcrest)
  (setq lsp-java-completion-favorite-static-members
        (vconcat lsp-java-completion-favorite-static-members
                 '("org.mockito.BDDMockito.*"
                   "org.hamcrest.MatcherAssert.*"
                   "org.hamcrest.Matchers.*"))))

;; Analiză statică a codului în timp real (Găsește bug-uri și vulnerabilități)
(use-package lsp-sonarlint
  :ensure t
  :after lsp-mode
  :custom
  (lsp-sonarlint-auto-download t)
  (lsp-sonarlint-enabled-analyzers '("java"))
  (lsp-sonarlint-modes-enabled '(java-mode java-ts-mode)))

;; Activați motorul Tree-Sitter pentru extensia .java
(use-package java-ts-mode
  :ensure nil
  :mode "\\.java\\'")

;; Suport pentru fișierele de configurare build (Gradle)
(use-package groovy-mode
  :ensure t
  :mode "\\.g\\(?:radle\\|roovy\\)\\'")
