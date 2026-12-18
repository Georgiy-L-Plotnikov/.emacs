;; -*- lexical-binding: t; -*-

;; * CORE & STARTUP
;; ===================================================================================
(setq native-comp-async-report-warnings-errors 'silent)
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))

(require 'package)
(setq package-archives '(("gnu"   . "https://gnu.org")
                         ("melpa" . "https://melpa.org")))
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;; * EDITOR DEFAULTS & SESSION MANAGEMENT
;; ===================================================================================
(cua-mode 1)
(delete-selection-mode 1)
(setopt use-short-answers t)

(tool-bar-mode -1)
(scroll-bar-mode -1)
(set-default 'cursor-type 'hbar)
(column-number-mode 1)
(overwrite-mode -1)

;; Remember cursor positions, history, recent files, and open buffers
(save-place-mode 1)
(savehist-mode 1)
(recentf-mode 1)
(setq desktop-save t)
(desktop-save-mode 1)

;; Auto-reload files changed on disk and smooth scrolling
(global-auto-revert-mode 1)
(setq scroll-step 2
      scroll-conservatively 10000)

;; * VISUALS & THEME
;; ===================================================================================
(load-theme 'deeper-blue t)

(set-face-attribute 'mode-line-buffer-id nil :background 'unspecified)
(set-face-attribute 'default nil
                    :background "black"
                    :foreground "cornsilk"
                    :weight 'light
                    :height 120
                    :family "PT Mono")

;; Line numbers (enabled in programming modes)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(setq-default display-line-numbers-width 4
              display-line-numbers-width-start nil)

(set-face-attribute 'line-number-current-line nil
                    :foreground "#E5C07B"
                    :background "#2c313c"
                    :weight 'bold)

;; * NAVIGATION & COMPLETION
;; ===================================================================================
;; Minibuffer completion UI
(use-package vertico
  :init (vertico-mode 1))

(use-package marginalia
  :init (marginalia-mode 1))

;; In-buffer popup completion
(use-package corfu
  :init (global-corfu-mode 1)
  :config
  (setq corfu-auto t
        corfu-auto-delay 0.1
        corfu-auto-prefix 1))

(setq tab-always-indent 'complete)
(add-to-list 'completion-styles 'initials t)

;; Snippets
(use-package yasnippet
  :config (yas-global-mode 1))

(use-package yasnippet-snippets
  :after yasnippet)

;; Buffer switcher (F2)
(use-package bs
  :ensure nil
  :config
  (setq bs-configurations
        '(("files" "^\\*scratch\\*" nil nil bs-visits-non-file bs-sort-buffer-interns-are-last)))
  (defun my-toggle-bs-show ()
    "Toggle the buffer-selection menu."
    (interactive)
    (if (string= (buffer-name) "*buffer-selection*")
        (bs-kill)
      (bs-show nil)))
  :bind ("<f2>" . my-toggle-bs-show))

;; Project file tree (F12)
(use-package sr-speedbar
  :bind ("<f12>" . sr-speedbar-toggle))

;; Code structure outline (F4 / C-F4)
(use-package imenu-list
  :bind (("<f4>"   . imenu-list-smart-toggle)
         ("C-<f4>" . imenu))
  :config
  (setq imenu-list-size 30
        imenu-list-position 'right))

;; * EDITING KEYBINDINGS
;; ===================================================================================
(defun my-select-all ()
  "Select the entire buffer."
  (interactive)
  (mark-whole-buffer))

(defun my-select-current-line ()
  "Select the entire current line."
  (interactive)
  (end-of-line)
  (set-mark (line-beginning-position)))

(defun my-move-line-down ()
  "Move the current line down by one line."
  (interactive)
  (transpose-lines 1))

(defun my-move-line-up ()
  "Move the current line up by one line."
  (interactive)
  (transpose-lines -1))

(global-set-key (kbd "M-f") #'my-select-all)
(global-set-key (kbd "M-b") #'eval-buffer)
(global-set-key (kbd "M-p") #'my-select-current-line)
(global-set-key (kbd "C-n") #'my-move-line-down)
(global-set-key (kbd "C-p") #'my-move-line-up)
(global-set-key (kbd "M-l") #'indent-rigidly)

;; * DELIMITERS & PARENS (NATIVE + RAINBOW)
;; ===================================================================================
;; Built-in auto-pairing (replaces smartparens with zero external overhead)
(electric-pair-mode 1)
(show-paren-mode 1)

(defun my-toggle-electric-pair ()
  "Toggle built-in electric-pair-mode."
  (interactive)
  (if electric-pair-mode
      (progn
        (electric-pair-mode -1)
        (message "Electric Pair Mode OFF"))
    (electric-pair-mode 1)
    (message "Electric Pair Mode ON")))

(global-set-key (kbd "<f1>") #'my-toggle-electric-pair)

;; Rainbow delimiters (C-c r)
(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode)
  :bind ("C-c r" . rainbow-delimiters-mode))

(custom-set-faces
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#FF0000" :weight bold))))
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#FF9A00" :weight bold))))
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#FFEA00" :weight bold))))
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#00FF00" :weight bold))))
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#B800FF" :weight bold))))
 '(rainbow-delimiters-depth-6-face ((t (:foreground "#3333FF" :weight bold))))
 '(rainbow-delimiters-depth-7-face ((t (:foreground "#00BFFF" :weight bold))))
 '(rainbow-delimiters-depth-8-face ((t (:foreground "#FF85CB" :weight bold))))
 '(rainbow-delimiters-depth-9-face ((t (:foreground "#A9A9A9" :weight bold))))
 '(rainbow-delimiters-mismatched-face ((t (:inherit rainbow-delimiters-unmatched-face))))
 '(rainbow-delimiters-unmatched-face ((t (:foreground "#FFFFFF" :background "#FF0000" :weight bold)))))

;; * C/C++ LSP (EGLOT + CLANGD) & BUILD
;; ===================================================================================
(use-package eglot
  :ensure nil
  :hook ((c-mode c-ts-mode c++-mode c++-ts-mode) . eglot-ensure)
  :config
  (add-to-list 'eglot-server-programs
               '((c-mode c-ts-mode c++-mode c++-ts-mode) . ("clangd"))))

;; Use LSP diagnostics exclusively in Flymake
(setq flymake-diagnostic-functions-alist nil)
(with-eval-after-load 'flymake
  (remove-hook 'flymake-diagnostic-functions 'flymake-proc-legacy-flymake))

;; Project build shortcut (F9)
(global-set-key (kbd "<f9>") (lambda () (interactive) (compile "./compile.sh")))

;; * ADDITIONAL LANGUAGES
;; ===================================================================================
(use-package spice-mode
  :mode ("\\.cir\\'" "\\.sp\\'" "\\.spi\\'" "\\.ckt\\'"))

(use-package cmake-mode
  :mode (("CMakeLists\\.txt\\'" . cmake-mode)
         ("\\.cmake\\'" . cmake-mode)))

;; * UNIVERSAL CODE FOLDING & COLORED TAGS (TAB / F5)
;; ===================================================================================
(defface my/tag-red     '((t (:foreground "#FF5555" :weight bold))) "Red inline tag.")
(defface my/tag-green   '((t (:foreground "#55FF55" :weight bold))) "Green inline tag.")
(defface my/tag-blue    '((t (:foreground "#55AAFF" :weight bold))) "Blue inline tag.")
(defface my/tag-yellow  '((t (:foreground "#FFFF55" :weight bold))) "Yellow inline tag.")
(defface my/tag-orange  '((t (:foreground "#FFAA00" :weight bold))) "Orange inline tag.")
(defface my/tag-cyan    '((t (:foreground "#00FFFF" :weight bold))) "Cyan inline tag.")
(defface my/tag-magenta '((t (:foreground "#FF55FF" :weight bold))) "Magenta inline tag.")

(defun my/setup-outline-colored-tags ()
  "Highlight inline color tags such as <red>, <green>, <blue>, etc."
  (font-lock-add-keywords
   nil
   '(("<red>"     . 'my/tag-red)
     ("<green>"   . 'my/tag-green)
     ("<blue>"    . 'my/tag-blue)
     ("<yellow>"  . 'my/tag-yellow)
     ("<orange>"  . 'my/tag-orange)
     ("<cyan>"    . 'my/tag-cyan)
     ("<magenta>" . 'my/tag-magenta)))
  (font-lock-flush))

(defun my/outline-collapse-to-top-level ()
  "Collapse all top-level (single-asterisk) outline headings."
  (interactive)
  (when (bound-and-true-p outline-minor-mode)
    (save-excursion
      (outline-show-all)
      (goto-char (point-max))
      (while (re-search-backward outline-regexp nil t)
        (when (= (length (or (match-string 1) "")) 1)
          (beginning-of-line)
          (outline-hide-subtree))))))

(defun my/outline-binary-cycle ()
  "Toggle visibility of the current outline heading on TAB, or indent normally."
  (interactive)
  (if (save-excursion (beginning-of-line) (looking-at outline-regexp))
      (let ((is-folded (save-excursion
                         (end-of-line)
                         (and (not (eobp))
                              (outline-invisible-p (1+ (point)))))))
        (if is-folded
            (progn
              (outline-show-children)
              (outline-show-entry))
          (outline-hide-subtree)))
    (indent-for-tab-command)))

(defun my/setup-universal-code-folding ()
  "Configure comment-aware outline folding and heading colors per major mode."
  (let* ((comment-char (cond
                        ((derived-mode-p 'c-mode 'c++-mode 'c-ts-mode 'c++-ts-mode) "//")
                        ((derived-mode-p 'lua-mode 'lua-ts-mode) "--")
                        ((derived-mode-p 'emacs-lisp-mode) ";;")
                        ((derived-mode-p 'text-mode) "")
                        (t "#")))
         (prefix (if (string-empty-p comment-char)
                     "^[ \t]*"
                   (concat "^[ \t]*" (regexp-quote comment-char) " "))))

    (setq-local outline-regexp (concat prefix "\\(\\*+\\)"))
    (setq-local outline-level (lambda () (length (match-string 1))))

    (outline-minor-mode 1)

    (font-lock-add-keywords
     nil
     `((,(concat "\\(" prefix "\\*+\\)\\(.*\\)$")
        (1 '(:foreground "#2A9D8F") t)
        (2 '(:foreground "#F4A261" :weight bold) prepend))))

    (define-key outline-minor-mode-map (kbd "<tab>") #'my/outline-binary-cycle)
    (define-key outline-minor-mode-map (kbd "TAB")   #'my/outline-binary-cycle)
    (my/setup-outline-colored-tags)
    (let ((buf (current-buffer)))
      (run-at-time 0 nil (lambda ()
			   (when (buffer-live-p buf)
			     (with-current-buffer buf
			       (my/outline-collapse-to-top-level))))))))
(global-set-key (kbd "<f5>") #'my/outline-collapse-to-top-level)
(dolist (hook '(python-mode-hook python-ts-mode-hook
				 c-mode-hook c-ts-mode-hook
				 c++-mode-hook c++-ts-mode-hook
				 lua-mode-hook lua-ts-mode-hook
				 R-mode-hook
				 sh-mode-hook bash-ts-mode-hook
				 emacs-lisp-mode-hook
				 text-mode-hook))
  (add-hook hook #'my/setup-universal-code-folding))







