;;; -*- lexical-binding: t -*-

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(blink-cursor-mode nil)
 '(custom-enabled-themes '(leuven-dark))
 '(tool-bar-mode nil))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(require 'server)
(unless (server-running-p)
  (server-start))

(with-eval-after-load 'tex-mode
  (setq-default tex-start-options "")
  (setq tex-start-options "-pdf -synctex=1 -interaction=nonstopmode")
  (setq tex-start-commands "")
  (setq tex-start-options-default "")
  (setq latex-run-command "latexmk")

  ;; Custom function to open PDF in qpdfview
  (defun my/qpdfview-open ()
    "Open the compiled PDF in qpdfview."
    (interactive)
    (let ((pdf-file (concat (file-name-sans-extension (tex-main-file)) ".pdf")))
      (if (file-exists-p pdf-file)
          (start-process "qpdfview" nil "qpdfview" "--unique" pdf-file)
        (message "PDF file not found: %s" pdf-file))))

  ;; Custom function for Forward Search (Emacs -> qpdfview)
  (defun my/qpdfview-forward-search ()
    "Open the corresponding PDF in qpdfview at the current line via SyncTeX."
    (interactive)
    (let* ((tex-file (buffer-file-name))
      (pdf-file (concat (file-name-sans-extension tex-file) ".pdf"))
      (line (number-to-string (line-number-at-pos)))
      (synctex-arg (format "%s#src:%s:%s:0" pdf-file tex-file line)))
      (if (file-exists-p pdf-file)
        (start-process "qpdfview" nil "qpdfview" "--unique" synctex-arg)
      (message "PDF file not found: %s" pdf-file))
    )
  )

  ;; Bind forward search to C-c C-v in built-in latex-mode
  (define-key latex-mode-map (kbd "C-c C-v") #'my/qpdfview-open)
  (define-key latex-mode-map (kbd "C-c C-g") #'my/qpdfview-forward-search)

  ;; Customize tex menu items
  (define-key tex-mode-map [menu-bar tex tex-view] nil)
  (easy-menu-add-item tex-mode-map '("menu-bar" "TeX")
    ["View PDF (qpdfview)" my/qpdfview-open t]
    "Tex Print")
  (easy-menu-add-item tex-mode-map '("menu-bar" "TeX")
    ["Forward Search (qpdfview)" my/qpdfview-forward-search t]
    "Tex Print")
)

