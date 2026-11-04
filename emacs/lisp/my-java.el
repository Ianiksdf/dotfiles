(use-package lsp-java
  :hook (java-mode . lsp-deferred)
  :bind (:map lsp-mode-map
              ("s-l g y" . lsp-java-type-hierarchy)
              ("s-1" . lsp-execute-code-action)
              ("s-l t m" . dap-java-run-test-method)
              ("s-l t c" . dap-java-run-test-class)
              ("s-l t d" . dap-java-debug-test-method))
  :custom
  (tab-width 4)
  :init
  (setq lsp-java-vmargs (list
                        "-XX:+UseG1GC"
                        "-XX:+UseStringDeduplication"))
  (which-key-add-key-based-replacements
    "s-l g y" "type hierarchy"
    "s-l t" "tests"
    "s-l t t" "run all tests"
    "s-l t m" "run test method"
    "s-l t d" "debug test method")

  :config
  (setq c-basic-offset 4
        lsp-java-format-settings-url (concat "file://" (file-truename (locate-user-emacs-file "eclipse-formatter.xml"))))
  (setq lsp-java-jdt-download-url "https://download.eclipse.org/jdtls/milestones/1.58.0/jdt-language-server-1.58.0-202604151538.tar.gz")
  (setq lsp-java-completion-favorite-static-members
        (vconcat lsp-java-completion-favorite-static-members
                 '("org.mockito.BDDMockito.*"
                   "org.hamcrest.MatcherAssert.*"
                   "org.hamcrest.Matchers.*"))))

(use-package lsp-sonarlint
  :after lsp-mode
  :custom
  (lsp-sonarlint-auto-download t)
  (lsp-sonarlint-enabled-analyzers '("java"))
  (lsp-sonarlint-modes-enabled '(java-mode)))
