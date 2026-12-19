;; -*- lexical-binding: t; -*-
(setq debug-on-error t)
;; Перенаправляем авто-сохранения в отдельный файл
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))



;; ВНИМАНИЕ: Строку (load custom-file) мы НЕ пишем. 
;; Благодаря этому Emacs будет писать туда, но никогда оттуда ничего не прочитает.


;; * ПОДКЛЮЧЕНИЕ СКЛАДОВ ПАКЕТОВ (СТРОГИЙ ПРИОРИТЕТ НАД ВСЕМ)
;; ===================================================================================
(require 'package)
(setq package-archives '(("gnu"   . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/"))) ; Склад MELPA теперь первый!
(package-initialize)

;; Принудительно скачиваем карту склада при первом запуске, если папка пуста
(unless package-archive-contents
  (package-refresh-contents))

;; Активация современной системы use-package
(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(eval-when-compile (require 'use-package))
(setq use-package-always-ensure t)


;; * КОМФОРТНЫЙ БЛОКНОТ-РЕЖИМ (СТАНДАРТНОЕ ПОВЕДЕНИЕ)
;; ===================================================================================
(cua-mode t)                     ; Стандартные Ctrl+C, Ctrl+V, Ctrl+Z и стрелочки
(delete-selection-mode 1)        ; Ввод текста заменяет выделенный кусок
(defalias 'yes-or-no-p 'y-or-n-p) ; Ответы y/n вместо yes/no

(tool-bar-mode -1)               ; Отключить иконки сверху
(scroll-bar-mode -1)             ; Отключить боковую полосу прокрутки
(set-default 'cursor-type 'hbar) ; Горизонтальный курсор
(column-number-mode t)           ; Номер колонки внизу экрана
(overwrite-mode -1)              ; Отключить случайный режим замены букв

;; Запоминать открытые файлы при выходе 

(save-place-mode 1)
(savehist-mode 1)
(recentf-mode 1)
(setq desktop-save t)


;; 1. Явно указываем путь к папке, где будет лежать файл сессии
;;(setq desktop-dirname "~/.emacs.d/my-sessions/")

;; 2. Указываем базовое имя файла (по умолчанию ".emacs.desktop")
;;(setq desktop-base-file-name ".emacs.desktop")

;; 3. Переопределяем пути поиска, чтобы Emacs читал сессию именно оттуда
;;(setq desktop-path (list desktop-dirname)) 

;; 4. Включаем сам режим автосохранения сессий
(desktop-save-mode 1)





(global-auto-revert-mode t)       ; Автообновление файлов (синхронизация с IAR)

(setq scroll-step 2 scroll-conservatively 10000) ; Плавный скроллинг


;; * ИНТЕРАКТИВНЫЙ ПОИСК КОМАНД С ПОДСКАЗКАМИ
;; ===================================================================================
(use-package vertico :init (vertico-mode t))
(use-package marginalia :init (marginalia-mode t))

;; ===================================================================================
;; 4. НАСТРОЙКА ВАШИХ ИНСТРУМЕНТОВ РАЗРАБОТКИ
;; ===================================================================================
;; Менеджер вкладок (буферов) на клавише F2
;; (use-package bs
;;   :ensure nil
;;   :config
;;   (setq bs-configurations '(("files" "^\\*scratch\\*" nil nil bs-visits-non-file bs-sort-buffer-interns-are-last)))
;;   :bind ("<f2>" . bs-show))


;;(global-set-key (kbd "<f2>") #'switch-to-buffer)




;; * MARKERS: BS-SHOW F2

(use-package bs
  :ensure nil
  :config
  ;; Ваша текущая рабочая конфигурация фильтрации
  (setq bs-configurations '(("files" "^\\*scratch\\*" nil nil bs-visits-non-file bs-sort-buffer-interns-are-last)))
  
  ;; Новая функция-переключатель для <f2>
  (defun my-toggle-bs-show ()
    "Показать меню bs-show, а при повторном нажатии закрыть его."
    (interactive)
    (if (string= (buffer-name) "*buffer-selection*")
        (bs-kill)        ; Если мы уже внутри меню bs-show, закрываем его
      (bs-show nil)))    ; Если нет — открываем
      
  :bind 
  ;; Привязываем функцию к F2 во всем Emacs
  ("<f2>" . my-toggle-bs-show))





;; * Автодополнение: используем современный встроенный движок Emacs (вместо проблемного AC)
(setq tab-always-indent 'complete)
(add-to-list 'completion-styles 'initials t)


;; * MARKERS: YASNIPPIT
;; Системные сниппеты шаблонов кода по кнопке TAB
(use-package yasnippet :config (yas-global-mode 1))


(use-package yasnippet-snippets
  :ensure t
  :after yasnippet) ; загрузить строго после самого движка YASnippet

;; * MARKERS: SPEEDBAR F12
;; Боковая панель файловой структуры проекта на F12
(use-package sr-speedbar :bind ("<f12>" . sr-speedbar-toggle))



;; * ВИЗУАЛЬНЫЕ НАСТРОЙКИ (ШРИФТ И ТЕМА)
;; ===================================================================================

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(deeper-blue))
 '(org-startup-truncated nil)
 '(recentf-mode t)
 )

;; (custom-set-faces
;;  ;; custom-set-faces was added by Custom.
;;  ;; If you edit it by hand, you could mess it up, so be careful.
;;  ;; Your init file should contain only one such instance.
;;  ;; If there is more than one, they won't work right.
;;  '(default ((t (:background "black" :foreground "cornsilk" :weight light :height 120 :family "PT Mono"))))
;;  '(rainbow-delimiters-depth-1-face ((t (:foreground "#FF0000" :weight bold))))
;;  '(rainbow-delimiters-depth-2-face ((t (:foreground "#FF9A00" :weight bold))))
;;  '(rainbow-delimiters-depth-3-face ((t (:foreground "#FFEA00" :weight bold))))
;;  '(rainbow-delimiters-depth-4-face ((t (:foreground "#00FF00" :weight bold))))
;;  '(rainbow-delimiters-depth-5-face ((t (:foreground "#B800FF" :weight bold))))
;;  '(rainbow-delimiters-depth-6-face ((t (:foreground "#3333FF" :weight bold))))
;;  '(rainbow-delimiters-depth-7-face ((t (:foreground "#00BFFF" :weight bold))))
;;  '(rainbow-delimiters-depth-8-face ((t (:foreground "#FF85CB" :weight bold))))
;;  '(rainbow-delimiters-depth-9-face ((t (:foreground "#A9A9A9" :weight bold))))
;;  '(rainbow-delimiters-mismatched-face ((t (:inherit rainbow-delimiters-unmatched-face))))
;;  '(rainbow-delimiters-unmatched-face ((t (:foreground "#FFFFFF" :background "#FF0000" :weight bold)))))


;; Настройка главного шрифта
(set-face-attribute 'default nil 
                    :background "black" 
                    :foreground "cornsilk" 
                    :weight 'light 
                    :height 120 
                    :family "PT Mono")



;; * Выделить все M-f
;; ===================================================================================
;; MARKERS: SELECT ALL
(defun select-all ()
  "Select all text in the current buffer."
  (interactive)
  (mark-whole-buffer))

(global-set-key (kbd "M-f") 'select-all)




;; * Обновить буфер M-b
;; ===================================================================================
;; MARKERS: EVAL-BUFFER
(global-set-key (kbd "M-b") 'eval-buffer)




;; * RAINBOW DELIMITERS (Emacs 29) C-c r
;; ===================================================================================
;; MARKERS: RAINBOW
(use-package rainbow-delimiters)
;;(require 'rainbow-delimiters)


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

;; Включать во всех языках программирования
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)

;; Быстрое включение/выключение
(global-set-key (kbd "C-c r") #'rainbow-delimiters-mode)



;; * smartparens F1
;; ===================================================================================
;; MARKERS: SMART PARENS
(use-package  smartparens)
;;(require 'smartparens-config)

;; Включаем умные скобки везде: в коде, текстах и конфигах
(add-hook 'prog-mode-hook #'smartparens-mode)
(add-hook 'text-mode-hook #'smartparens-mode)
(add-hook 'conf-mode-hook #'smartparens-mode)

;; Включаем подсветку парной скобки средствами smartparens
;; (show-smartparens-mode +1)

;; Настройка удобных клавиш для управления скобками
(define-key smartparens-mode-map (kbd "C-<right>") 'sp-forward-slurp-sexp)
(define-key smartparens-mode-map (kbd "C-<left>")  'sp-forward-barf-sexp)


;; (add-hook 'emacs-lisp-mode-hook #'smartparens-strict-mode)

;; (global-set-key (kbd "<f6>") 'smartparens-mode)


(defun my-toggle-smartparens-strict ()
  "Переключает одновременно smartparens-mode и smartparens-strict-mode."
  (interactive)
  (if smartparens-mode
      (progn
        (smartparens-strict-mode -1)
        (smartparens-mode -1)
        (message "Smartparens и Strict-mode ВЫКЛЮЧЕНЫ"))
    (progn
      (smartparens-mode 1)
      (smartparens-strict-mode 1)
      (message "Smartparens и Strict-mode ВКЛЮЧЕНЫ"))))

;; Привязываем нашу новую функцию на клавишу F6
(global-set-key (kbd "<f1>") 'my-toggle-smartparens-strict)


;; * НАСТРОЙКА ФОЛДИНГА КОДА (HIDESHOW) — БЕЗ ПАКЕТОВ F3
;; ===================================================================================
;; MARKERS: folding
;; (use-package hideshow
;;   :ensure nil ; Встроенный пакет, скачивать не нужно
;;   :hook (prog-mode . hs-minor-mode))

;; ;; Автоматически включаем фолдинг во всех файлах с кодом
;; (add-hook 'prog-mode-hook #'hs-minor-mode)
;; (add-hook 'text-mode-hook #'hs-minor-mode)
;; (add-hook 'conf-mode-hook #'hs-minor-mode)


;; (global-set-key (kbd "<f3>") 'hs-toggle-hiding)




;; * Нумерация строк в формате 
;; ===================================================================================
;; MARKERS: String numeration

;; 1. Активируем встроенный быстрый режим нумерации строк
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; 2. Фиксируем минимальную ширину полосы на 4 символа (код перестанет прыгать)
(setq-default display-line-numbers-width 4)

;; 3. Отключаем динамический расчет ширины на основе размера файла
(setq-default display-line-numbers-width-start nil)

;; 4. Красим только активную цифру текущей строки (нативные стили Emacs)
(set-face-attribute 'line-number-current-line nil
                    :foreground "#E5C07B"   ; Цвет активной цифры (желтый)
                    :background "#2c313c"   ; Фон под активным номером
                    :weight 'bold)          ; Делаем жирным



;; * LLVM CLANGD
;; MARKERS: LLVM
;; sudo apt install clang clangd
;; -------- Eglot (LSP client) --------
;; В Emacs 29.3 eglot встроен по умолчанию, скачивать не нужно
(use-package eglot
  :ensure nil
  :hook (c-mode . eglot-ensure))

;; -------- Указываем путь к clangd --------
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(c-mode . ("clangd"))))

;; ;; -------- Компиляция через Clang (Без .exe) --------
;; (defun my-compile-c ()
;;   (interactive)
;;   (compile
;;    (format "clang -g \"%s\" -o \"%s\""
;;            (buffer-file-name)
;;            (file-name-sans-extension (buffer-file-name)))))

;; (global-set-key (kbd "<f9>") #'my-compile-c)

;; ;; -------- Запуск скомпилированного файла --------
;; (defun my-run-c ()
;;   (interactive)
;;   (compile
;;    (concat "" (file-name-sans-extension (buffer-file-name)))))

;; (global-set-key (kbd "<f10>") #'my-run-c)






(global-set-key (kbd "<f9>") (lambda () (interactive) (compile "./compile.sh")))





;; ===== Интерфейс автодополнения (Corfu) =====
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode)
  :config
  ;; Настройки автодополнения перенесены внутрь :config, 
  ;; чтобы они применялись строго после загрузки пакета corfu
  (setq corfu-auto t)
  (setq corfu-auto-delay 0.1)
  (setq corfu-auto-prefix 1))



;; Silence old legacy Flymake backend fallback errors completely
(setq flymake-diagnostic-functions-alist nil)

;; Configure Flymake to strictly use modern external LSP errors only
(with-eval-after-load 'flymake
  (remove-hook 'flymake-diagnostic-functions 'flymake-proc-legacy-flymake))

;; Ensure Eglot (the native LSP client) starts automatically for C/C++ files
(add-hook 'c-mode-hook 'eglot-ensure)


;; * ORG MODE
;; =========================================================
;; MARKERS: ORG-MODE


(use-package org)

(setq org-directory "~/org")

;; Красивое сворачивание
 (setq org-startup-folded 'content)	

;; Следовать ссылкам Enter
:: (setq org-return-follows-link t)

;; Подсветка синтаксиса в коде
(setq org-src-fontify-natively t)

;; TAB работает как надо
 (setq org-src-tab-acts-natively t)

;; Скрывать маркеры форматирования
;; (setq org-hide-emphasis-markers t)

;; Индентация заголовков
 (add-hook 'org-mode-hook #'org-indent-mode)

;; Быстрый доступ
;; (global-set-key (kbd "<f8>") #'org-open-at-point)0
;; (global-set-key (kbd "C-c o") #'org-store-link)



(defun my-new-note (title)
  "Создать и открыть новую заметку."
  (interactive "sNote's name: ")
  (let* ((name (replace-regexp-in-string
                "[^a-zA-Z0-9_-]"
                "-"
                (downcase title)))
         (file (expand-file-name
                (concat name ".org")
                org-directory)))
    (find-file file)
    (when (= (point-max) 1)
      (insert "#+title: " title "\n\n"))))

(global-set-key (kbd "M-n") #'my-new-note)



;; (defun my-new-note ()
;;   (interactive)
;;   (let* ((title (read-string "Название: "))
;;          (tags  (read-string "Теги: "))
;;          (file  (expand-file-name
;;                  (concat
;;                   (replace-regexp-in-string
;;                    " " "-"
;;                    (downcase title))
;;                   ".org")
;;                  org-directory)))
;;     (find-file file)
;;     (when (= (point-max) 1)
;;       (insert "#+title: " title "\n")
;;       (insert "#+filetags: :" tags ":\n\n"))))

;; (global-set-key (kbd "C-c n") #'my-new-note)


(add-hook 'org-mode-hook 'display-line-numbers-mode)


;; MARKERS: ORG-MODE TAG COLORS

;; (setq org-tag-faces
;;       '(("work"  . (:foreground "orange" :weight bold))
;;         ("home"  . (:foreground "cyan"))
;;         ("crypt" . (:foreground "white" :background "red" :weight bold))
;;         ("sol"   . (:foreground "#61afef" :slant italic))))


(setq org-tag-faces
      '(("red"     . (:foreground "#ff4500" :weight bold))  ; Каждый (Красный)
        ("orange"  . (:foreground "#ffa500" :weight bold))  ; Охотник (Оранжевый)
        ("yellow"  . (:foreground "#ffff00" :weight bold))  ; Желает (Желтый)
        ("green"   . (:foreground "#32cd32" :weight bold))  ; Знать (Зеленый)
        ("blue"    . (:foreground "#00bfff" :weight bold))  ; Где (Голубой)
        ("indigo"  . (:foreground "#1e90ff" :weight bold))  ; Сидит (Синий)
        ("violet"  . (:foreground "#ba55d3" :weight bold)))) ; Фазан (Фиолетовый)


;; (use-package org-appear
;;   :ensure t
;;   :hook (org-mode . org-appear-mode)
;;   :config
;;   ;; Включаем автопоказ для всех типов скрытых элементов
;;   (setq org-appear-autoemphasis t)   ; Для жирного, курсива и моноширинного
;;   (setq org-appear-autolinks t)      ; Показывает сырые URL внутри красивых ссылок
;;   (setq org-appear-autosubmarkers t) ; Для подстрочных знаков (_)
;;   ;; Задержка перед появлением в секундах (0 — мгновенно)
;;   (setq org-appear-delay 0.0))

;; ===================================================================================
;; ORG-MODE VIEW MODES (TEXT VS GRAPHICAL)
;; ===================================================================================

;; ;; 1. Функция: Отображать все как чистый исходный текст
;; (defun my-org-show-as-text ()
;;   "Отображает org-файл в виде чистого текста со всей технической разметкой."
;;   (interactive)
;;   (when (derived-mode-p 'org-mode)
;;     (setq org-descriptive-links nil)       ; Показывать полные ссылки [[url][текст]]
;;     (org-restart-font-lock)                ; Перечитать стили
;;     (org-remove-inline-images)             ; Скрыть встроенные картинки
;;     (org-clear-latex-preview)              ; Скрыть превью LaTeX формул
;;     (visible-mode 1)                       ; Принудительно показать скрытые маркеры (* / _)
;;     (message "Режим отображения: Чистый текст (Исходный код)")))

;; ;; 2. Функция: Отображать все в виде графических элементов
;; (defun my-org-show-as-graphics ()
;;   "Скрывает разметку и рендерит ссылки, картинки и LaTeX-формулы."
;;   (interactive)
;;   (when (derived-mode-p 'org-mode)
;;     (setq org-descriptive-links t)         ; Скрывать техническую часть ссылок
;;     (org-restart-font-lock)                ; Перечитать стили
;;     (org-display-inline-images)            ; Рендерить картинки прямо в буфере
;;     (org-latex-preview '(16))              ; Рендерить ВСЕ LaTeX формулы в документе
;;     (visible-mode -1)                      ; Спрятать маркеры стилей (* / _)
;;     (message "Режим отображения: Графика и интерактивные элементы")))

;; ;; -------- Привязка горячих клавиш --------
;; (with-eval-after-load 'org
;;   (define-key org-mode-map (kbd "<f4>") #'my-org-show-as-text)
;;   (define-key org-mode-map (kbd "<f5>") #'my-org-show-as-graphics))



;; * LaTeX
;; ===================================================================================
;; MARKERS: LaTeX


;;sudo apt install texlive-latex-extra texlive-science
;;sudo apt install texlive-latex-base texlive-fonts-recommended dvipng


;; (with-eval-after-load 'org
;;   ;; 1. Устанавливаем белый цвет текста (#FFFFFF) и черный цвет фона (#000000)
;;   (setq org-format-latex-options
;;         (plist-put org-format-latex-options :foreground "#FFFFFF"))
;;   (setq org-format-latex-options
;;         (plist-put org-format-latex-options :background "#000000"))
  
;;   ;; 2. Оставляем комфортный увеличенный масштаб для читаемости
;;   (setq org-format-latex-options
;;         (plist-put org-format-latex-options :scale 2)))



;; * MAXIMA
;; ===================================================================================

;; sudo apt install clang clangd;; MARKERS: maxima

;;sudo apt install gnuplot gnuplot-x11
;;sudo apt install build-essential
;;sudo apt install maxima-emacs
;;sudo apt install dvisvgm
;;sudo apt install texlive-latex-extra texlive-science




;; (with-eval-after-load 'org
;;   ;; Включаем язык Maxima в список разрешенных языков Babel
;;   (org-babel-do-load-languages
;;    'org-babel-load-languages
;;    '((maxima . t))))


;; ;; Автоматически обновлять отображение картинок в буфере после выполнения кода
;; (add-hook 'org-babel-after-execute-hook #'org-display-inline-images)

;; (setq org-image-actual-width nil)


;; ;; Регистрируем maxima-mode в системе, чтобы Org-Babel не выдавал ошибку
;; (autoload 'maxima-mode "maxima" "Maxima mode" t)
;; (autoload 'maxima "maxima" "Maxima interaction" t)

;; ;; Связываем блоки #+BEGIN_SRC maxima с установленным режимом
;; (add-to-list 'org-src-lang-modes '("maxima" . maxima))

;; ;; Костыль для исправления официального бага пакета maxima-emacs в Ubuntu
;; (defvar maxima-vars-1 nil)


;; ;; Исправление бага Emacs 29 с определением размеров SVG-картинок от Gnuplot
;;  (setq max-image-size nil)
;;  (setq org-image-actual-width nil)

;; (setq max-image-size nil)

;; (setq org-startup-with-latex-preview t)

;; (setq org-confirm-babel-evaluate nil)






;; * SELECT SRTING WHOLE M-p
;; ===================================================================================
;; MARKERS: select whole string

(defun select-current-line ()
  "Выделить текущую строку целиком."
  (interactive)
  (end-of-line)
  (set-mark (line-beginning-position)))
  
(global-set-key (kbd "M-p") 'select-current-line)



;; * Функция для перемещения строки C-n C-p
;; ===================================================================================
;; MARKERS: moving string


;; Функция для перемещения строки ВНИЗ (эквивалент C-x C-t)
(defun my-move-line-down ()
  "Переместить текущую строку на одну позицию вниз."
  (interactive)
  (transpose-lines 1))

;; Функция для перемещения строки ВВЕРХ (эквивалент M-- C-x C-t)
(defun my-move-line-up ()
  "Переместить текущую строку на одну позицию вверх."
  (interactive)
  (transpose-lines -1))

;; Очищаем C-b, чтобы Emacs разрешил делать из него префикс
;;(global-unset-key (kbd "C-b"))


;; Назначаем новые горячие клавиши
(global-set-key (kbd "C-n") 'my-move-line-down)
(global-set-key (kbd "C-p") 'my-move-line-up)

;; 
;; * Отображение структуры кода F4
;; ===================================================================================
;; MARKERS: imenu

(use-package imenu-list
  :ensure t
  :bind (("<f4>" . imenu-list-smart-toggle)) ; Открытие и закрытие панели по клавише F3
  :config
  ;; Настройка ширины боковой панели (в символах)
  (setq imenu-list-size 30)
  ;; Показывать панель строго справа
  (setq imenu-list-position 'right))

(global-set-key (kbd "C-<f4>") 'imenu)



;; * MARKERS: org-mode truncate
;; ===================================================================================

;;

;; (with-eval-after-load 'org
;;   (add-hook 'org-mode-hook
;;             (lambda ()
;;               ;; Явно вызываем логику системного меню "Wrap at Window Edge"
;;               (setq-local visual-line-mode nil)
;;               (setq-local word-wrap nil)
;;               (setq-local truncate-lines nil))))



;; * MARKERS: multiple-cursors
;; ===================================================================================


;; (use-package multiple-cursors
;;   :ensure t
;;   :bind (;; 1. Добавить курсор на СЛЕДУЮЩЕЕ совпадение (как Ctrl+D в VS Code)
;;          ("C->" . mc/mark-next-like-this)
;;          ;; 2. Добавить курсор на ПРЕДЫДУЩЕЕ совпадение
;;          ("C-<" . mc/mark-previous-like-this)
;;          ;; 3. Выделить ВЕЬ ТЕКСТ, совпадающий с выделенным словом
;;          ("C-c C-<" . mc/mark-all-like-this)
;;          ;; 4. Интерактивный клик мышкой (Ctrl + Клик добавляет новый курсор)
;;          ("C-S-<mouse-1>" . mc/add-cursor-on-click)))



;; * MARKERS: Режим для смещения блока M-l
;; ===================================================================================
;;Move several string together
(global-set-key (kbd "M-l") 'indent-rigidly)






;; * АВТОМАТИЧЕСКОЕ СВОРАЧИВАНИЕ КОДА ВНУТРИ ФАЙЛА .EMACS TAB F5








;; (defun my/outline-collapse-to-top-level ()
;;   "Apply outline-hide-subtree strictly to every single-asterisk header."
;;   (interactive)
;;   (when (bound-and-true-p outline-minor-mode)
;;     (save-excursion
;;       ;; 1. Сначала полностью разворачиваем файл для сброса состояний
;;       (outline-show-all)
      
;;       ;; 2. Переходим в самый конец файла
;;       (goto-char (point-max))
      
;;       ;; 3. Ищем все заголовки по регулярному выражению от конца к началу
;;       (while (re-search-backward outline-regexp nil t)
;;         (let* ((line-text (buffer-substring-no-properties (line-beginning-position) (line-end-position)))
;;                ;; Считаем количество звездочек в текущей строке
;;                (asterisk-count (if (string-match "\\*+" line-text)
;;                                    (length (match-string 0 line-text))
;;                                  0)))
;;           ;; 4. Если нашли заголовок верхнего уровня (ровно ОДНА звезда)
;;           (when (= asterisk-count 1)
;;             ;; Переводим курсор на этот заголовок и жестко применяем outline-hide-subtree
;;             (beginning-of-line)
;;             (outline-hide-subtree)))))))




;; (add-hook 'find-file-hook #'my/outline-collapse-to-top-level)




;; (global-set-key (kbd "<f5>") #'my/outline-collapse-to-top-level)










;; (defun my/setup-universal-code-folding ()
;;   "Dynamically adjust outline-regexp, highlighting symbols in green and text in bold orange."
;;   (outline-minor-mode 1)
;;   (let ((comment-char (cond
;;                        ((derived-mode-p 'c-mode 'c++-mode) "//")
;;                        ((derived-mode-p 'lua-mode) "--")
;;                        ((derived-mode-p 'emacs-lisp-mode) ";;")
;;                        ((derived-mode-p 'text-mode) "") ; Для TXT заголовки без комментариев
;;                        (t "#"))))
    
;;     ;; Настраиваем регулярное выражение для outline
;;     (if (string= comment-char "")
;;         (setq-local outline-regexp "^[ \t]*\\(\\*+\\)")
;;       (setq-local outline-regexp (concat "^[ \t]*" (regexp-quote comment-char) " \\(\\*+\\)"))))
  
;;   ;; НАСТРОЙКА ПОДСВЕТКИ ДЛЯ ВСЕХ РЕЖИМОВ
;;   (if (derived-mode-p 'text-mode)
;;       ;; Правило для текстового режима (Группа 1 - звезды, Группа 2 - текст)
;;       (font-lock-add-keywords nil
;;                               '(("^[ \t]*\\(\\*+\\)\\(.*\\)$"
;;                                  (1 '(:foreground "#2A9D8F") t)
;;                                  (2 '(:foreground "#F4A261" :weight bold) t))))
    
;;     ;; Правило для языков программирования (C, Elisp, Python, Lua и др.)
;;     (let* ((cc (cond ((derived-mode-p 'c-mode 'c++-mode) "//")
;;                      ((derived-mode-p 'lua-mode) "--")
;;                      ((derived-mode-p 'emacs-lisp-mode) ";;")
;;                      (t "#")))
;;            ;; ИСПРАВЛЕНИЕ: Разделяем регулярное выражение строго на две изолированные группы
;;            ;; Группа 1: только значки начала (например, // *)
;;            ;; Группа 2: только последующий текст надписи
;;            (code-regex (concat "^\\([ \t]*" (regexp-quote cc) " \\*+\\)\\(.*\\)$")))
      
;;       (font-lock-add-keywords nil
;;                               `((,code-regex
;;                                  (1 '(:foreground "#2A9D8F") t)           ; Значки (// *) -> Зеленый
;;                                  (2 '(:foreground "#F4A261" :weight bold) prepend)))))) ; Текст -> Оранжевый Жирный
  
;;   ;; Жесткий перехват ТАБа поверх мажорного режима
;;   (local-set-key (kbd "<tab>") 'my/outline-binary-cycle)

;; (my/setup-outline-colored-tags)
  
;;   (local-set-key (kbd "TAB") 'my/outline-binary-cycle))



;; ;; Привязываем функцию ко всем хукам активации языков
;; (add-hook 'python-mode-hook     'my/setup-universal-code-folding)
;; (add-hook 'c-mode-hook          'my/setup-universal-code-folding)
;; (add-hook 'c++-mode-hook        'my/setup-universal-code-folding)
;; (add-hook 'lua-mode-hook        'my/setup-universal-code-folding)
;; (add-hook 'R-mode-hook          'my/setup-universal-code-folding)
;; (add-hook 'sh-mode-hook         'my/setup-universal-code-folding)
;; (add-hook 'emacs-lisp-mode-hook 'my/setup-universal-code-folding)
;; (add-hook 'text-mode-hook       'my/setup-universal-code-folding)

;; ;; =====================================================================
;; ;; 🎛️ BINARY TOGGLE SYSTEM
;; ;; =====================================================================

;; (defun my/outline-binary-cycle ()
;;   "Binary TAB clicker for code headers (Toggle Fold/Unfold)."
;;   (interactive)
;;   (let ((is-heading (save-excursion 
;;                       (beginning-of-line) 
;;                       (looking-at outline-regexp))))
;;     (if is-heading
;;         (let ((should-show
;;                (save-excursion
;;                  (end-of-line)
;;                  (if (eobp)
;;                      nil
;;                    ;; Заглядываем на следующую строку. Если она скрыта — разворачиваем.
;;                    (outline-invisible-p (1+ (point)))))))
;;           (if should-show
;;               (progn
;;                 (outline-show-children)
;;                 (outline-show-entry))
;;             (outline-hide-subtree)))
;;       ;; Если мы не на заголовке — работает стандартный отступ кода
;;       (indent-for-tab-command))))
















;; (defface my/tag-red
;;   '((t (:foreground "#FF5555" :weight bold)))
;;   "")

;; (defface my/tag-green
;;   '((t (:foreground "#55FF55" :weight bold)))
;;   "")

;; (defface my/tag-blue
;;   '((t (:foreground "#55AAFF" :weight bold)))
;;   "")

;; (defface my/tag-yellow
;;   '((t (:foreground "#FFFF55" :weight bold)))
;;   "")

;; (defface my/tag-orange
;;   '((t (:foreground "#FFAA00" :weight bold)))
;;   "")

;; (defface my/tag-cyan
;;   '((t (:foreground "#00FFFF" :weight bold)))
;;   "")

;; (defface my/tag-magenta
;;   '((t (:foreground "#FF55FF" :weight bold)))
;;   "")


;; (defun my/setup-outline-colored-tags ()
;;   "Подсветка тегов <red> <green> <blue> ..."
;;   (font-lock-add-keywords
;;    nil
;;    '(("<red>"     . 'my/tag-red)
;;      ("<green>"   . 'my/tag-green)
;;      ("<blue>"    . 'my/tag-blue)
;;      ("<yellow>"  . 'my/tag-yellow)
;;      ("<orange>"  . 'my/tag-orange)
;;      ("<cyan>"    . 'my/tag-cyan)
;;      ("<magenta>" . 'my/tag-magenta)))
;;   (font-lock-flush)
;;   (font-lock-ensure))


;; (defun my/outline-collapse-to-top-level ()
;;   "Apply outline-hide-subtree strictly to every single-asterisk header."
;;   (interactive)
;;   (when (bound-and-true-p outline-minor-mode)
;;     (save-excursion
;;       (outline-show-all)
;;       (goto-char (point-max))
;;       (while (re-search-backward outline-regexp nil t)
;;         ;; Берём длину именно группы (\\*+) из outline-regexp
;;         (let ((asterisk-count (if (match-string 1)
;;                                   (length (match-string 1))
;;                                 0)))
;;           (when (= asterisk-count 1)
;;             (beginning-of-line)
;;             (outline-hide-subtree)))))))

;; (global-set-key (kbd "<f5>") #'my/outline-collapse-to-top-level)

;; (defun my/setup-universal-code-folding ()
;;   "Dynamically adjust outline-regexp, highlighting symbols in green and text in bold orange."
;;   (let ((comment-char (cond
;;                        ;; Добавлена поддержка c-ts-mode и c++-ts-mode
;;                        ((derived-mode-p 'c-mode 'c++-mode 'c-ts-mode 'c++-ts-mode) "//")
;;                        ((derived-mode-p 'lua-mode 'lua-ts-mode) "--")
;;                        ((derived-mode-p 'emacs-lisp-mode) ";;")
;;                        ((derived-mode-p 'text-mode) "")
;;                        (t "#"))))
    
;;     ;; Сначала задаём outline-regexp, ПОТОМ включаем outline-minor-mode
;;     (if (string= comment-char "")
;;         (setq-local outline-regexp "^[ \t]*\\(\\*+\\)")
;;       (setq-local outline-regexp (concat "^[ \t]*" (regexp-quote comment-char) " \\(\\*+\\)")))
    
;;     ;; Указываем уровень заголовка по длине первой группы (количеству звёзд)
;;     (setq-local outline-level (lambda () (length (match-string 1))))
    
;;     (outline-minor-mode 1)

;;     ;; Настройка подсветки
;;     (if (derived-mode-p 'text-mode)
;;         (font-lock-add-keywords nil
;;                                 '(("^[ \t]*\\(\\*+\\)\\(.*\\)$"
;;                                    (1 '(:foreground "#2A9D8F") t)
;;                                    (2 '(:foreground "#F4A261" :weight bold) t))))
;;       (let ((code-regex (concat "^\\([ \t]*" (regexp-quote comment-char) " \\*+\\)\\(.*\\)$")))
;;         (font-lock-add-keywords nil
;;                                 `((,code-regex
;;                                    (1 '(:foreground "#2A9D8F") t)
;;                                    (2 '(:foreground "#F4A261" :weight bold) prepend)))))))

;;   ;; Перехват TAB через minor-mode-map (надёжнее, чем local-set-key в c-mode)
;;   (define-key outline-minor-mode-map (kbd "<tab>") #'my/outline-binary-cycle)
;;   (define-key outline-minor-mode-map (kbd "TAB") #'my/outline-binary-cycle)

;;   (my/setup-outline-colored-tags)

;;   ;; Автосворачивание после полной инициализации буфера
;;   (run-at-time 0 nil #'my/outline-collapse-to-top-level))

;; ;; Хуки для обычных режимов и режимов Tree-sitter (-ts-mode)
;; (dolist (hook '(python-mode-hook python-ts-mode-hook
;;                 c-mode-hook c-ts-mode-hook
;;                 c++-mode-hook c++-ts-mode-hook
;;                 lua-mode-hook lua-ts-mode-hook
;;                 R-mode-hook
;;                 sh-mode-hook bash-ts-mode-hook
;;                 emacs-lisp-mode-hook
;;                 text-mode-hook))
;;   (add-hook hook #'my/setup-universal-code-folding))






;; =====================================================================
;; 🎨 COLORED TAGS SETUP
;; =====================================================================

(defface my/tag-red
  '((t (:foreground "#FF5555" :weight bold)))
  "")

(defface my/tag-green
  '((t (:foreground "#55FF55" :weight bold)))
  "")

(defface my/tag-blue
  '((t (:foreground "#55AAFF" :weight bold)))
  "")

(defface my/tag-yellow
  '((t (:foreground "#FFFF55" :weight bold)))
  "")

(defface my/tag-orange
  '((t (:foreground "#FFAA00" :weight bold)))
  "")

(defface my/tag-cyan
  '((t (:foreground "#00FFFF" :weight bold)))
  "")

(defface my/tag-magenta
  '((t (:foreground "#FF55FF" :weight bold)))
  "")

(defun my/setup-outline-colored-tags ()
  "Подсветка тегов <red> <green> <blue> ..."
  (font-lock-add-keywords
   nil
   '(("<red>"     . 'my/tag-red)
     ("<green>"   . 'my/tag-green)
     ("<blue>"    . 'my/tag-blue)
     ("<yellow>"  . 'my/tag-yellow)
     ("<orange>"  . 'my/tag-orange)
     ("<cyan>"    . 'my/tag-cyan)
     ("<magenta>" . 'my/tag-magenta)))
  (font-lock-flush)
  (font-lock-ensure))

;; =====================================================================
;; 🎛️ BINARY TOGGLE & COLLAPSE FUNCTIONS
;; =====================================================================

(defun my/outline-collapse-to-top-level ()
  "Apply outline-hide-subtree strictly to every single-asterisk header."
  (interactive)
  (when (bound-and-true-p outline-minor-mode)
    (save-excursion
      (outline-show-all)
      (goto-char (point-max))
      (while (re-search-backward outline-regexp nil t)
        (let ((asterisk-count (if (match-string 1)
                                  (length (match-string 1))
                                0)))
          (when (= asterisk-count 1)
            (beginning-of-line)
            (outline-hide-subtree)))))))

(defun my/outline-binary-cycle ()
  "Binary TAB clicker for code headers (Toggle Fold/Unfold)."
  (interactive)
  (let ((is-heading (save-excursion
                      (beginning-of-line)
                      (looking-at outline-regexp))))
    (if is-heading
        (let ((should-show
               (save-excursion
                 (end-of-line)
                 (if (eobp)
                     nil
                   (outline-invisible-p (1+ (point)))))))
          (if should-show
              (progn
                (outline-show-children)
                (outline-show-entry))
            (outline-hide-subtree)))
      (indent-for-tab-command))))

;; =====================================================================
;; 📂 UNIVERSAL CODE FOLDING SETUP
;; =====================================================================

(defun my/setup-universal-code-folding ()
  "Dynamically adjust outline-regexp, highlighting symbols in green and text in bold orange."
  (let ((comment-char (cond
                       ((derived-mode-p 'c-mode 'c++-mode 'c-ts-mode 'c++-ts-mode) "//")
                       ((derived-mode-p 'lua-mode 'lua-ts-mode) "--")
                       ((derived-mode-p 'emacs-lisp-mode) ";;")
                       ((derived-mode-p 'text-mode) "")
                       (t "#"))))

    ;; Настраиваем регулярное выражение и уровень заголовка ДО запуска outline-minor-mode
    (if (string= comment-char "")
        (setq-local outline-regexp "^[ \t]*\\(\\*+\\)")
      (setq-local outline-regexp (concat "^[ \t]*" (regexp-quote comment-char) " \\(\\*+\\)")))

    (setq-local outline-level (lambda () (length (match-string 1))))

    (outline-minor-mode 1)

    ;; Настройка подсветки заголовков
    (if (derived-mode-p 'text-mode)
        (font-lock-add-keywords nil
                                '(("^[ \t]*\\(\\*+\\)\\(.*\\)$"
                                   (1 '(:foreground "#2A9D8F") t)
                                   (2 '(:foreground "#F4A261" :weight bold) t))))
      (let ((code-regex (concat "^\\([ \t]*" (regexp-quote comment-char) " \\*+\\)\\(.*\\)$")))
        (font-lock-add-keywords nil
                                `((,code-regex
                                   (1 '(:foreground "#2A9D8F") t)
                                   (2 '(:foreground "#F4A261" :weight bold) prepend))))))

    ;; Перехват TAB через карту outline-minor-mode
    (define-key outline-minor-mode-map (kbd "<tab>") #'my/outline-binary-cycle)
    (define-key outline-minor-mode-map (kbd "TAB") #'my/outline-binary-cycle)

    ;; Подсветка цветных тегов
    (when (fboundp 'my/setup-outline-colored-tags)
      (my/setup-outline-colored-tags))

    ;; Автосворачивание верхнего уровня после полной инициализации буфера
    (let ((buf (current-buffer)))
      (run-at-time 0 nil (lambda ()
                           (when (buffer-live-p buf)
                             (with-current-buffer buf
                               (my/outline-collapse-to-top-level))))))))

;; =====================================================================
;; 🔗 HOOKS & KEYBINDINGS
;; =====================================================================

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












;; * Reinbow for outline




;; * NGSpice Моделирование эл цепей


(use-package spice-mode
  :mode ("\\.cir\\'" "\\.sp\\'" "\\.spi\\'" "\\.ckt\\'"))


















;; * Common Lisp

;; sudo apt-get install sbcl
;; package-list-packages
;; Настройка среды Common Lisp
;; (use-package slime
;;   :ensure t
;;   :init
;;   ;; Жёстко прописываем путь к SBCL до загрузки пакета
;;   (setq inferior-lisp-program "sbcl")
;;   :config
;;   ;; Включаем продвинутый режим интерактива
;;   (setq slime-contribs '(slime-fancy)))







;; * Scheme
;; sudo apt install guile-3.0

;; Настройка среды Scheme через Geiser
;; (use-package geiser-guile
;;   :ensure t
;;   :defer t
;;   :init
;;   ;; Указываем путь к компилятору Guile Scheme
;;   (setq geiser-guile-binary "guile")
;;   :config
;;   ;; Автоматически запускать REPL при открытии файлов Scheme
;;   (setq geiser-active-implementations '(guile)))


;; * CMake

;; ===== Подсветка синтаксиса для CMakeLists.txt =====
(use-package cmake-mode
  :ensure t
  :mode (("CMakeLists\\.txt\\'" . cmake-mode)
         ("\\.cmake\\'" . cmake-mode)))








;; * Packages for Emacs
;; sudo apt update && sudo apt install -y build-essential
;; sudo apt install clang clangd
;; sudo apt install -y ngspice octave
;; sudo apt install -y gnuplot
;; sudo apt install -y octave-signal octave-control
