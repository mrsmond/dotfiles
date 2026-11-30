;; -*- mode: emacs-lisp; lexical-binding: t -*-
;; This file is loaded by Spacemacs at startup.
;; It must be stored in your home directory.

(defun dotspacemacs/layers ()
  "Layer configuration:
This function should only modify configuration layer settings."
  (setq-default
   ;; Base distribution to use. This is a layer contained in the directory
   ;; `+distribution'. For now available distributions are `spacemacs-base'
   ;; or `spacemacs'. (default 'spacemacs)
   dotspacemacs-distribution 'spacemacs

   ;; Lazy installation of layers (i.e. layers are installed only when a file
   ;; with a supported type is opened). Possible values are `all', `unused'
   ;; and `nil'. `unused' will lazy install only unused layers (i.e. layers
   ;; not listed in variable `dotspacemacs-configuration-layers'), `all' will
   ;; lazy install any layer that support lazy installation even the layers
   ;; listed in `dotspacemacs-configuration-layers'. `nil' disable the lazy
   ;; installation feature and you have to explicitly list a layer in the
   ;; variable `dotspacemacs-configuration-layers' to install it.
   ;; (default 'unused)
   dotspacemacs-enable-lazy-installation 'unused

   ;; If non-nil then Spacemacs will ask for confirmation before installing
   ;; a layer lazily. (default t)
   dotspacemacs-ask-for-lazy-installation nil

   ;; List of additional paths where to look for configuration layers.
   ;; Paths must have a trailing slash (i.e. "~/.mycontribs/")
   dotspacemacs-configuration-layer-path '()

   ;; List of configuration layers to load.
   dotspacemacs-configuration-layers
   '(
     ;; ----------------------------------------------------------------
     ;; Example of useful layers you may want to use right away.
     ;; Uncomment some layer names and press `SPC f e R' (Vim style) or
     ;; `M-m f e R' (Emacs style) to install them.
     ;; ----------------------------------------------------------------
     auto-completion
     emacs-lisp
     (evil-snipe :variables
                 evil-snipe-enable-alternate-f-and-t-behaviors t)
     git
     helm
     multiple-cursors
     (org :variables
          ;; See https://github.com/Somelauw/evil-org-mode/blob/master/doc/keythemes.org
          ;; This will add todo keybindings, so I can use t on a TODO heading
          org-want-todo-bindings t
          org-enable-transclusion-support t
          )
     spell-checking
     version-control
     ;; bookmarks
     bm
     yaml
     csv
     octave
     (llm-client :variables
                 llm-client-enable-gptel t)
     )

   ;; List of additional packages that will be installed without being wrapped
   ;; in a layer (generally the packages are installed only and should still be
   ;; loaded using load/require/use-package in the user-config section below in
   ;; this file). If you need some configuration for these packages, then
   ;; consider creating a layer. You can also put the configuration in
   ;; `dotspacemacs/user-config'. To use a local version of a package, use the
   ;; `:location' property: '(your-package :location "~/path/to/your-package/")
   ;; Also include the dependencies as they will not be resolved automatically.
   dotspacemacs-additional-packages '(
                                      helm-org-rifle
                                      helm-org
                                      org-super-agenda
                                      rainbow-mode
                                      wgrep-helm
                                      org-noter
                                      math-preview
                                      org-ql
                                      org-transclusion
                                      org-modern
                                      elsqlite
                                      vulpea
                                      vulpea-journal
                                      (vulpea-capf :location (recipe
                                                              :fetcher github
                                                              :repo "neonmei/vulpea-capf"))
                                      (gptel-oauth :location (recipe
                                                              :fetcher github
                                                              :repo "colobas/gptel-oauth"))
                                      )

   ;; A list of packages that cannot be updated.
   dotspacemacs-frozen-packages '()

   ;; A list of packages that will not be installed and loaded.
   dotspacemacs-excluded-packages '()

   ;; Defines the behaviour of Spacemacs when installing packages.
   ;; Possible values are `used-only', `used-but-keep-unused' and `all'.
   ;; `used-only' installs only explicitly used packages and deletes any unused
   ;; packages as well as their unused dependencies. `used-but-keep-unused'
   ;; installs only the used packages but won't delete unused ones. `all'
   ;; installs *all* packages supported by Spacemacs and never uninstalls them.
   ;; (default is `used-only')
   dotspacemacs-install-packages 'used-but-keep-unused))

(defun dotspacemacs/init ()
  "Initialization:
This function is called at the very beginning of Spacemacs startup,
before layer configuration.
It should only modify the values of Spacemacs settings."
  ;; This setq-default sexp is an exhaustive list of all the supported
  ;; spacemacs settings.
  (setq-default
   ;; Maximum allowed time in seconds to contact an ELPA repository.
   ;; (default 5)
   dotspacemacs-elpa-timeout 5

   ;; Set `gc-cons-threshold' and `gc-cons-percentage' when startup finishes.
   ;; This is an advanced option and should not be changed unless you suspect
   ;; performance issues due to garbage collection operations.
   ;; (default '(100000000 0.1))
   dotspacemacs-gc-cons '(100000000 0.1)

   ;; Set `read-process-output-max' when startup finishes.
   ;; This defines how much data is read from a foreign process.
   ;; Setting this >= 1 MB should increase performance for lsp servers
   ;; in emacs 27.
   ;; (default (* 1024 1024))
   dotspacemacs-read-process-output-max (* 1024 1024)

   ;; If non-nil then Spacelpa repository is the primary source to install
   ;; a locked version of packages. If nil then Spacemacs will install the
   ;; latest version of packages from MELPA. Spacelpa is currently in
   ;; experimental state please use only for testing purposes.
   ;; (default nil)
   dotspacemacs-use-spacelpa nil

   ;; If non-nil then verify the signature for downloaded Spacelpa archives.
   ;; (default t)
   dotspacemacs-verify-spacelpa-archives t

   ;; If non-nil then spacemacs will check for updates at startup
   ;; when the current branch is not `develop'. Note that checking for
   ;; new versions works via git commands, thus it calls GitHub services
   ;; whenever you start Emacs. (default nil)
   dotspacemacs-check-for-update nil

   ;; If non-nil, a form that evaluates to a package directory. For example, to
   ;; use different package directories for different Emacs versions, set this
   ;; to `emacs-version'. (default 'emacs-version)
   dotspacemacs-elpa-subdirectory 'emacs-version

   ;; One of `vim', `emacs' or `hybrid'.
   ;; `hybrid' is like `vim' except that `insert state' is replaced by the
   ;; `hybrid state' with `emacs' key bindings. The value can also be a list
   ;; with `:variables' keyword (similar to layers). Check the editing styles
   ;; section of the documentation for details on available variables.
   ;; (default 'vim)
   dotspacemacs-editing-style 'vim

   ;; If non-nil show the version string in the Spacemacs buffer. It will
   ;; appear as (spacemacs version)@(emacs version)
   ;; (default t)
   dotspacemacs-startup-buffer-show-version t

   ;; Specify the startup banner. Default value is `official', it displays
   ;; the official spacemacs logo. An integer value is the index of text
   ;; banner, `random' chooses a random text banner in `core/banners'
   ;; directory. A string value must be a path to an image format supported
   ;; by your Emacs build.
   ;; If the value is nil then no banner is displayed. (default 'official)
   dotspacemacs-startup-banner 'official

   ;; Scale factor controls the scaling (size) of the startup banner. Default
   ;; value is `auto' for scaling the logo automatically to fit all buffer
   ;; contents, to a maximum of the full image height and a minimum of 3 line
   ;; heights. If set to a number (int or float) it is used as a constant
   ;; scaling factor for the default logo size.
   dotspacemacs-startup-banner-scale 'auto

   ;; List of items to show in startup buffer or an association list of
   ;; the form `(list-type . list-size)`. If nil then it is disabled.
   ;; Possible values for list-type are:
   ;; `recents' `recents-by-project' `bookmarks' `projects' `agenda' `todos'.
   ;; List sizes may be nil, in which case
   ;; `spacemacs-buffer-startup-lists-length' takes effect.
   ;; The exceptional case is `recents-by-project', where list-type must be a
   ;; pair of numbers, e.g. `(recents-by-project . (7 .  5))', where the first
   ;; number is the project limit and the second the limit on the recent files
   ;; within a project.
   dotspacemacs-startup-lists '((recents . 5)
                                (projects . 7))

   ;; True if the home buffer should respond to resize events. (default t)
   dotspacemacs-startup-buffer-responsive t

   ;; Show numbers before the startup list lines. (default t)
   dotspacemacs-show-startup-list-numbers t

   ;; The maximum delay in seconds between number key presses. (default 0.4)
   dotspacemacs-startup-buffer-multi-digit-delay 0.4

   ;; If non-nil, show file icons for entries and headings on Spacemacs home buffer.
   ;; This has no effect in terminal or if "nerd-icons" package or the font
   ;; is not installed. (default nil)
   dotspacemacs-startup-buffer-show-icons nil

   ;; Default major mode for a new empty buffer. Possible values are mode
   ;; names such as `text-mode'; and `nil' to use Fundamental mode.
   ;; (default `text-mode')
   dotspacemacs-new-empty-buffer-major-mode 'text-mode

   ;; Default major mode of the scratch buffer (default `text-mode')
   dotspacemacs-scratch-mode 'text-mode

   ;; If non-nil, *scratch* buffer will be persistent. Things you write down in
   ;; *scratch* buffer will be saved and restored automatically.
   dotspacemacs-scratch-buffer-persistent nil

   ;; If non-nil, `kill-buffer' on *scratch* buffer
   ;; will bury it instead of killing.
   dotspacemacs-scratch-buffer-unkillable nil

   ;; Initial message in the scratch buffer, such as "Welcome to Spacemacs!"
   ;; (default nil)
   dotspacemacs-initial-scratch-message nil

   ;; List of themes, the first of the list is loaded when spacemacs starts.
   ;; Press `SPC T n' to cycle to the next theme in the list (works great
   ;; with 2 themes variants, one dark and one light). A theme from external
   ;; package can be defined with `:package', or a theme can be defined with
   ;; `:location' to download the theme package, refer the themes section in
   ;; DOCUMENTATION.org for the full theme specifications.
   dotspacemacs-themes '(zenburn
                         spacemacs-dark
                         )

   ;; Set the theme for the Spaceline. Supported themes are `spacemacs',
   ;; `all-the-icons', `custom', `doom', `vim-powerline' and `vanilla'. The
   ;; first three are spaceline themes. `doom' is the doom-emacs mode-line.
   ;; `vanilla' is default Emacs mode-line. `custom' is a user defined themes,
   ;; refer to the DOCUMENTATION.org for more info on how to create your own
   ;; spaceline theme. Value can be a symbol or list with additional properties.
   ;; (default '(spacemacs :separator wave :separator-scale 1.5))
   dotspacemacs-mode-line-theme '(spacemacs :separator wave :separator-scale 1.5)

   ;; If non-nil the cursor color matches the state color in GUI Emacs.
   ;; (default t)
   dotspacemacs-colorize-cursor-according-to-state t

   ;; Default font or prioritized list of fonts. This setting has no effect when
   ;; running Emacs in terminal. The font set here will be used for `default' and
   ;; `fixed-pitch' faces. The `:size' can be specified as
   ;; a non-negative integer (pixel size), or a floating-point (point size).
   ;; Point size is recommended, because it's device independent. (default 10.0)
   dotspacemacs-default-font '("Hack"
                               :size 10.0
                               :weight normal
                               :width normal
                               :powerline-scale 1.1)

   ;; Default icons font, it can be `all-the-icons' or `nerd-icons'.
   dotspacemacs-default-icons-font 'all-the-icons

   ;; The leader key (default "SPC")
   dotspacemacs-leader-key "SPC"

   ;; The key used for Emacs commands `M-x' (after pressing on the leader key).
   ;; (default "SPC")
   dotspacemacs-emacs-command-key "SPC"

   ;; The key used for Vim Ex commands (default ":")
   dotspacemacs-ex-command-key ":"

   ;; The leader key accessible in `emacs state' and `insert state'
   ;; (default "M-m")
   dotspacemacs-emacs-leader-key "M-m"

   ;; Major mode leader key is a shortcut key which is the equivalent of
   ;; pressing `<leader> m`. Set it to `nil` to disable it. (default ",")
   dotspacemacs-major-mode-leader-key ","

   ;; Major mode leader key accessible in `emacs state' and `insert state'.
   ;; (default "C-M-m" for terminal mode, "M-<return>" for GUI mode).
   ;; Thus M-RET should work as leader key in both GUI and terminal modes.
   ;; C-M-m also should work in terminal mode, but not in GUI mode.
   dotspacemacs-major-mode-emacs-leader-key (if window-system "M-<return>" "C-M-m")

   ;; These variables control whether separate commands are bound in the GUI to
   ;; the key pairs `C-i', `TAB' and `C-m', `RET'.
   ;; Setting it to a non-nil value, allows for separate commands under `C-i'
   ;; and TAB or `C-m' and `RET'.
   ;; In the terminal, these pairs are generally indistinguishable, so this only
   ;; works in the GUI. (default nil)
   dotspacemacs-distinguish-gui-tab nil

   ;; Name of the default layout (default "Default")
   dotspacemacs-default-layout-name "Default"

   ;; If non-nil the default layout name is displayed in the mode-line.
   ;; (default nil)
   dotspacemacs-display-default-layout nil

   ;; If non-nil then the last auto saved layouts are resumed automatically upon
   ;; start. (default nil)
   dotspacemacs-auto-resume-layouts t

   ;; If non-nil, auto-generate layout name when creating new layouts. Only has
   ;; effect when using the "jump to layout by number" commands. (default nil)
   dotspacemacs-auto-generate-layout-names nil

   ;; Size (in MB) above which spacemacs will prompt to open the large file
   ;; literally to avoid performance issues. Opening a file literally means that
   ;; no major mode or minor modes are active. (default is 1)
   dotspacemacs-large-file-size 1

   ;; Location where to auto-save files. Possible values are `original' to
   ;; auto-save the file in-place, `cache' to auto-save the file to another
   ;; file stored in the cache directory and `nil' to disable auto-saving.
   ;; (default 'cache)
   dotspacemacs-auto-save-file-location 'cache

   ;; Maximum number of rollback slots to keep in the cache. (default 5)
   dotspacemacs-max-rollback-slots 5

   ;; If non-nil, the paste transient-state is enabled. While enabled, after you
   ;; paste something, pressing `C-j' and `C-k' several times cycles through the
   ;; elements in the `kill-ring'. (default nil)
   dotspacemacs-enable-paste-transient-state nil

   ;; Which-key delay in seconds. The which-key buffer is the popup listing
   ;; the commands bound to the current keystroke sequence. (default 0.4)
   dotspacemacs-which-key-delay 0.4

   ;; Which-key frame position. Possible values are `right', `bottom' and
   ;; `right-then-bottom'. right-then-bottom tries to display the frame to the
   ;; right; if there is insufficient space it displays it at the bottom.
   ;; It is also possible to use a posframe with the following cons cell
   ;; `(posframe . position)' where position can be one of `center',
   ;; `top-center', `bottom-center', `top-left-corner', `top-right-corner',
   ;; `top-right-corner', `bottom-left-corner' or `bottom-right-corner'
   ;; (default 'bottom)
   dotspacemacs-which-key-position 'bottom

   ;; Control where `switch-to-buffer' displays the buffer. If nil,
   ;; `switch-to-buffer' displays the buffer in the current window even if
   ;; another same-purpose window is available. If non-nil, `switch-to-buffer'
   ;; displays the buffer in a same-purpose window even if the buffer can be
   ;; displayed in the current window. (default nil)
   dotspacemacs-switch-to-buffer-prefers-purpose nil

   ;; Make consecutive tab key presses after commands such as
   ;; `spacemacs/alternate-buffer' (SPC TAB) cycle through previous
   ;; buffers/windows/etc. Please see the option's docstring for more information.
   ;; Set the option to t in order to enable cycling for all current and
   ;; future cycling commands. Alternatively, choose a subset of the currently
   ;; supported commands: '(alternate-buffer alternate-window). (default nil)
   dotspacemacs-enable-cycling nil

   ;; Whether side windows (such as those created by treemacs or neotree)
   ;; are kept or minimized by `spacemacs/toggle-maximize-window' (SPC w m).
   ;; (default t)
   dotspacemacs-maximize-window-keep-side-windows t

   ;; If nil, no load-hints enabled. If t, enable the `load-hints' which will
   ;; put the most likely path on the top of `load-path' to reduce walking
   ;; through the whole `load-path'. It's an experimental feature to speedup
   ;; Spacemacs on Windows. Refer the FAQ.org "load-hints" session for details.
   dotspacemacs-enable-load-hints nil

   ;; If non-nil, enable the `package-quickstart' feature to avoid activating
   ;; all package autoloads one by one.
   ;; Requires building and maintaining a quickstart autoload file for all
   ;; installed packages.
   ;; Refer to the FAQ.org "package-quickstart" section for details.
   ;; (default nil)
   dotspacemacs-enable-package-quickstart nil

   ;; If non-nil a progress bar is displayed when spacemacs is loading. This
   ;; may increase the boot time on some systems and emacs builds, set it to
   ;; nil to boost the loading time. (default t)
   dotspacemacs-loading-progress-bar t

   ;; If non-nil the frame is fullscreen when Emacs starts up. (default nil)
   ;; (Emacs 24.4+ only)
   dotspacemacs-fullscreen-at-startup nil

   ;; If non-nil `spacemacs/toggle-fullscreen' will not use native fullscreen.
   ;; Use to disable fullscreen animations in OSX. (default nil)
   dotspacemacs-fullscreen-use-non-native nil

   ;; If non-nil the frame is maximized when Emacs starts up.
   ;; Takes effect only if `dotspacemacs-fullscreen-at-startup' is nil.
   ;; (default t) (Emacs 24.4+ only)
   dotspacemacs-maximized-at-startup t

   ;; If non-nil the frame is undecorated when Emacs starts up. Combine this
   ;; variable with `dotspacemacs-maximized-at-startup' to obtain fullscreen
   ;; without external boxes. Also disables the internal border. (default nil)
   dotspacemacs-undecorated-at-startup nil

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's active or selected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-active-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's inactive or deselected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-inactive-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes the
   ;; transparency level of a frame background when it's active or selected. Transparency
   ;; can be toggled through `toggle-background-transparency'. (default 90)
   dotspacemacs-background-transparency 90

   ;; If non-nil show the titles of transient states. (default t)
   dotspacemacs-show-transient-state-title t

   ;; If non-nil show the color guide hint for transient state keys. (default t)
   dotspacemacs-show-transient-state-color-guide t

   ;; If non-nil unicode symbols are displayed in the mode line.
   ;; If you use Emacs as a daemon and wants unicode characters only in GUI set
   ;; the value to quoted `display-graphic-p'. (default t)
   dotspacemacs-mode-line-unicode-symbols t

   ;; If non-nil smooth scrolling (native-scrolling) is enabled. Smooth
   ;; scrolling overrides the default behavior of Emacs which recenters point
   ;; when it reaches the top or bottom of the screen. (default t)
   dotspacemacs-smooth-scrolling t

   ;; Show the scroll bar while scrolling. The auto hide time can be configured
   ;; by setting this variable to a number. (default t)
   dotspacemacs-scroll-bar-while-scrolling t

   ;; Control line numbers activation.
   ;; If set to `t', `relative' or `visual' then line numbers are enabled in all
   ;; `prog-mode' and `text-mode' derivatives. If set to `relative', line
   ;; numbers are relative. If set to `visual', line numbers are also relative,
   ;; but only visual lines are counted. For example, folded lines will not be
   ;; counted and wrapped lines are counted as multiple lines.
   ;; This variable can also be set to a property list for finer control:
   ;; '(:relative nil
   ;;   :visual nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;; When used in a plist, `visual' takes precedence over `relative'.
   ;; (default nil)
   dotspacemacs-line-numbers nil

   ;; Code folding method. Possible values are `evil', `origami' and `vimish'.
   ;; (default 'evil)
   dotspacemacs-folding-method 'evil

   ;; If non-nil and `dotspacemacs-activate-smartparens-mode' is also non-nil,
   ;; `smartparens-strict-mode' will be enabled in programming modes.
   ;; (default nil)
   dotspacemacs-smartparens-strict-mode nil

   ;; If non-nil smartparens-mode will be enabled in programming modes.
   ;; (default t)
   dotspacemacs-activate-smartparens-mode t

   ;; If non-nil pressing the closing parenthesis `)' key in insert mode passes
   ;; over any automatically added closing parenthesis, bracket, quote, etc...
   ;; This can be temporary disabled by pressing `C-q' before `)'.
   ;; Only effective when `dotspacemacs-activate-smartparens-mode' is non-nil.
   ;; Redundant when `smartparens-strict-mode' is enabled. (default nil)
   dotspacemacs-smart-closing-parenthesis nil

   ;; Select a scope to highlight delimiters. Possible values are `any',
   ;; `current', `all' or `nil'. Default is `all' (highlight any scope and
   ;; emphasis the current one). (default 'all)
   dotspacemacs-highlight-delimiters 'all

   ;; If non-nil, start an Emacs server if one is not already running.
   ;; (default nil)
   dotspacemacs-enable-server nil

   ;; Set the emacs server socket location.
   ;; If nil, uses whatever the Emacs default is, otherwise a directory path
   ;; like \"~/.emacs.d/server\". It has no effect if
   ;; `dotspacemacs-enable-server' is nil.
   ;; (default nil)
   dotspacemacs-server-socket-dir nil

   ;; If non-nil, advise quit functions to keep server open when quitting.
   ;; (default nil)
   dotspacemacs-persistent-server nil

   ;; List of search tool executable names. Spacemacs uses the first installed
   ;; tool of the list. Supported tools are `rg', `ag', `ack' and `grep'.
   ;; (default '("rg" "ag" "ack" "grep"))
   dotspacemacs-search-tools '("rg" "ag" "ack" "grep")

   ;; The backend used for undo/redo functionality. Possible values are
   ;; `undo-redo', `undo-fu' and `undo-tree' see also `evil-undo-system'.
   ;; Note that saved undo history does not get transferred when changing
   ;; your undo system from or to undo-tree. (default `undo-redo')
   dotspacemacs-undo-system 'undo-redo

   ;; Format specification for setting the frame title.
   ;; %a - the `abbreviated-file-name', or `buffer-name'
   ;; %t - `projectile-project-name'
   ;; %I - `invocation-name'
   ;; %S - `system-name'
   ;; %U - contents of $USER
   ;; %b - buffer name
   ;; %f - visited file name
   ;; %F - frame name
   ;; %s - process status
   ;; %p - percent of buffer above top of window, or Top, Bot or All
   ;; %P - percent of buffer above bottom of window, perhaps plus Top, or Bot or All
   ;; %m - mode name
   ;; %n - Narrow if appropriate
   ;; %z - mnemonics of buffer, terminal, and keyboard coding systems
   ;; %Z - like %z, but including the end-of-line format
   ;; If nil then Spacemacs uses default `frame-title-format' to avoid
   ;; performance issues, instead of calculating the frame title by
   ;; `spacemacs/title-prepare' all the time.
   ;; (default "%I@%S")
   dotspacemacs-frame-title-format "%I@%S"

   ;; Format specification for setting the icon title format
   ;; (default nil - same as frame-title-format)
   dotspacemacs-icon-title-format nil

   ;; Color highlight trailing whitespace in all prog-mode and text-mode derived
   ;; modes such as c++-mode, python-mode, emacs-lisp, html-mode, rst-mode etc.
   ;; (default t)
   dotspacemacs-show-trailing-whitespace nil

   ;; Delete whitespace while saving buffer. Possible values are `all'
   ;; to aggressively delete empty line and long sequences of whitespace,
   ;; `trailing' to delete only the whitespace at end of lines, `changed' to
   ;; delete only whitespace for changed lines or `nil' to disable cleanup.
   ;; The variable `global-spacemacs-whitespace-cleanup-modes' controls
   ;; which major modes have whitespace cleanup enabled or disabled
   ;; by default.
   ;; (default nil)
   dotspacemacs-whitespace-cleanup nil

   ;; If non-nil activate `clean-aindent-mode' which tries to correct
   ;; virtual indentation of simple modes. This can interfere with mode specific
   ;; indent handling like has been reported for `go-mode'.
   ;; If it does deactivate it here.
   ;; (default t)
   dotspacemacs-use-clean-aindent-mode t

   ;; Accept SPC as y for prompts if non-nil. (default nil)
   dotspacemacs-use-SPC-as-y nil

   ;; If non-nil shift your number row to match the entered keyboard layout
   ;; (only in insert state). Currently supported keyboard layouts are:
   ;; `qwerty-us', `qwertz-de' and `querty-ca-fr'.
   ;; New layouts can be added in `spacemacs-editing' layer.
   ;; (default nil)
   dotspacemacs-swap-number-row nil

   ;; Either nil or a number of seconds. If non-nil zone out after the specified
   ;; number of seconds. (default nil)
   dotspacemacs-zone-out-when-idle nil

   ;; Run `spacemacs/prettify-org-buffer' when
   ;; visiting README.org files of Spacemacs.
   ;; (default nil)
   dotspacemacs-pretty-docs nil

   ;; If nil the home buffer shows the full path of agenda items
   ;; and todos. If non-nil only the file name is shown.
   dotspacemacs-home-shorten-agenda-source nil

   ;; If non-nil then byte-compile some of Spacemacs files.
   dotspacemacs-byte-compile nil))

(defun dotspacemacs/user-env ()
  "Environment variables setup.
This function defines the environment variables for your Emacs session. By
default it calls `spacemacs/load-spacemacs-env' which loads the environment
variables declared in `~/.spacemacs.env' or `~/.spacemacs.d/.spacemacs.env'.
See the header of this file for more information."
  (spacemacs/load-spacemacs-env)
  )

(defun dotspacemacs/user-init ()
  "Initialization for user code:
This function is called immediately after `dotspacemacs/init', before layer
configuration.
It is mostly for variables that should be set before packages are loaded.
If you are unsure, try setting them in `dotspacemacs/user-config' first."
  ;; Limit the number of async processes to avoid emacs on Windows causing an
  ;; error about "too many pipe", which happens when installing packages and
  ;; compiling them
  ;; From: https://web.archive.org/web/20220928200259/https://ddavis.io/posts/emacs-native-centos7/#deferred-and-asynchronous-compilation
  (setq native-comp-deferred-compilation t)
  (setq native-comp-async-query-on-exit t)
  (setq native-comp-async-jobs-number 4)
  (setq native-comp-async-report-warnings-errors nil)

  ;; From: https://gist.github.com/kiennq/cfe57671bab3300d3ed849a7cbf2927c
  (use-package async
    :ensure t
    :defer 5
    :init
    (setq async-bytecomp-allowed-packages '(all))
    :config
    ;; async compiling package
    (async-bytecomp-package-mode t)
    (dired-async-mode 1)
    ;; limit number of async processes
    (eval-when-compile
      (require 'cl-lib))
    (defvar async-maximum-parallel-procs 4)
    (defvar async--parallel-procs 0)
    (defvar async--queue nil)
    (defvar-local async--cb nil)
    (advice-add #'async-start :around
                (lambda (orig-func func &optional callback)
                  (if (>= async--parallel-procs async-maximum-parallel-procs)
                      (push `(,func ,callback) async--queue)
                    (cl-incf async--parallel-procs)
                    (let ((future (funcall orig-func func
                                           (lambda (re)
                                             (cl-decf async--parallel-procs)
                                             (when async--cb (funcall async--cb re))
                                             (when-let (args (pop async--queue))
                                               (apply #'async-start args))))))
                      (with-current-buffer (process-buffer future)
                        (setq async--cb callback)))))
                '((name . --queue-dispatch)))
    )
  )
;; Wrap all my org config into one function
;;
;; I pasted in the elements to custom-set-variables from my previous .spacemacs
;; but they would disappear after I reloaded it. So I've put it here.
(defun dgraham/org-config ()
  ;; Org mode org files to scan
  ;;; This isn't recursive, but any more org files added to these
  ;;; directories will automatically be included in the agenda
  ;;; If you want both then do this:
  ;;;   (load-library "find-lisp")
  ;;;
  ;;;   (add-hook 'org-agenda-mode-hook (lambda ()
  ;;;   (setq org-agenda-files
  ;;;         (find-lisp-find-files "~/Dropbox/GTD/ActiveProjects" "\.org$"))
  ;;;   ))
  (setq org-directory (expand-file-name (f-join (getenv "USERPROFILE") "ownCloud/org")))
  ;; Even though I use vulpea, the notes are still under roam
  (setq org-roam-directory (f-join org-directory "roam"))
  ;; Put here to avoid org-roam from picking up template files as they have ID properties
  (setq dgraham/org-template-directory (f-join org-directory "templates"))
  (setq org-default-notes-file (f-join org-directory "inbox.org"))

  ;; I use a hook to add files here that contain TODOs
  (setq org-agenda-files (list (f-join org-directory "ast")))

  ;; Define this here for consistency across files
  (setq org-todo-keywords
        '(
          ;; TODO Workflow
          (sequence
           ;; Open states
           ;; The first letter in brackets is the shortcut when changing state
           ;; ! means add a timestamp, but no note
           ;; @ mean add a note with timestamp
           "TODO(t!)"
           "NEXT(n!)"
           "STARTED(s!)"
           ;; Here the @ means a timestamped note on entry to the state, while
           ;; on exit from the state as given by /, just add a timestamp, no
           ;; note
           "WAITING(w@/!)"
           "|"
           ;; Done states
           "DONE(d!)"
           "CANCELLED(c@)"
           "DEFERRED(f@)"
           )
          ;; Question workflow
          (sequence "OPEN(!)" "|" "ANSWERED(!)")
          )
        )

  (setq org-agenda-skip-scheduled-if-done t
        org-agenda-skip-deadline-if-done t)

  ;; TODO Priorities are A, B, C, and D, with A highest
  (setq org-priority-highest ?A
        org-priority-default ?B
        org-priority-lowest  ?D)

  ;; Enable org-indent-mode by default, which indents text according to level
  ;; and hides stars
  ;; On a per-file basis this can be turned off with
  ;; #+STARTUP: noindent
  (setq org-startup-indented t)

  ;; By default, org-refile will only consider top-level targets, change
  ;; this to consider up to 5 levels down. Helm will display this as a
  ;; long list
  (setq org-refile-targets '((org-agenda-files :maxlevel . 5)))

  ;; This must be off to allow helm create its list correctly
  (setq org-outline-path-complete-in-steps nil)

  ;; Create new parents
  (setq org-refile-allow-creating-parent-nodes 'confirm)

  ;; Put file name first, which also allows you to refile to a top-level
  ;; heading
  (setq org-refile-use-outline-path 'file)

  ;; This is needed to stop occurrences of underscore being interpreted
  ;; as subscripts (same for ^ as super-script)
  (setq org-use-sub-superscripts '{})
  (setq org-export-with-sub-superscripts '{})

  (setq org-capture-templates
        ;; Note the backtick so I cat use functions in constructing the list
        `(
          ("t" "Todo [inbox]" entry
           ;; inbox gets used as a bucket so don't put it under Tasks like work.org
           (file ,(concat org-directory "/inbox.org"))
           "* TODO %?\n:LOGBOOK:\n- State \"TODO\"       from            %U\n:END:\nCreated from %a.")

          ("a" "Acronym" entry
           (file+headline ,(concat org-roam-directory "/ast/20220317161021-glossary.org") "Acronyms")
           "* %^{Acronym}\n:PROPERTIES:\n:ID: %(org-id-new)\n:DESCRIPTION: %^{Description}\n:END:\n%?")

          ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
          ("r" "Reviews")
          ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
          ;; Reviews are under a different category for two reasons:
          ;;   1. Although they are work based now, they should be for everything
          ;;   2. Leads to a nicer grouping of weekly, monthly, and yearly
          ("rw" "Weekly review" plain
                                        ; target
           ;; Make sure you manually create the folder with the year
           (file dgraham/org-capture-target-for-weekly-review)

                                        ; template
           (file ,(concat dgraham/org-template-directory "/reviews/weekly_review.org"))
           )
          ;;("rm" "Monthly review" plain
          ;; target
          ;; template
          ;;(file ,(concat dgraham/org-template-directory "/reviews/monthly_review.org"))
                                        ; )
          ;;("ry" "Yearly review" plain
          ;;(file ,(concat dgraham/org-template-directory "/reviews/yearly_review.org"))
          ;; )
          )
        )

  ;; When I add a TODO I want this recorded with a time stamp as then I know
  ;; when I created it
  (setq org-treat-insert-todo-heading-as-state-change t)

  ;; I have an org agenda layout with the TODOs as one buffer and the week
  ;; agenda as another, so I need to make them sticky to have both at once. I
  ;; have to refresh manually though
  ;;(customize-set-variable org-agenda-sticky t)

  ;; Put info on state changes of TODO keyword and CLOCK entries into the
  ;; LOGBOOK drawer.
  ;; No need to set org-clock-into-drawer as this sets it
  (setq org-log-into-drawer t)

  ;; Add notes when clocking out
  (setq org-log-note-clock-out t)

  ;; Before an image, add:
  ;; #+ATTR_ORG: :width 300px
  ;; or
  ;; #+ATTR_ORG: :width 50%
  ;;
  ;; To change the width of the image. If that property isn't given it will
  ;; display the image in it's original size
  (setq org-image-actual-width nil)

  ;;; From https://out-of-cheese-error.netlify.app/spacemacs-config
  ;;;
  ;;; Run command describe-char on the character to reveal the name, hex code
  ;;; and font used to render (Hack doesn't render these symbols and used Deja Vu
  ;;; Mono which looks horrible, so I installed Symbola).
  ;;;
  ;;; Use command insert-char then type the following names
  ;;; ballot box (#x2610)= ☐
  ;;; ballot box with check (#x2611) = ☑
  ;;; shadowed white circle (#x274d) = ❍
  ;;; #x means the number is in hex
  ;;; the two numbers below are a range, see
  ;;; http://www.fileformat.info/info/unicode/block/index.htm for ranges, this covers "Miscellaneous Symbols" and "Dingbats"
  (set-fontset-font t '(#x2600 . #x27bf) "Symbola")

  (add-hook 'org-mode-hook (lambda ()
                             "Beautify Org Checkbox Symbol"
                             (push '("[ ]" . "☐") prettify-symbols-alist)
                             (push '("[X]" . "☑" ) prettify-symbols-alist)
                             (push '("[-]" . "❍" ) prettify-symbols-alist)
                             (prettify-symbols-mode)))

  (add-hook 'org-mode-hook 'turn-on-auto-fill)

  ;; Make sure the checkbox blends in and doesn't have a weird box around it.
  ;; This assumes the zenburn theme.
  ;; org-checkbox face not loaded until org-faces is loaded
  (with-eval-after-load 'org-faces
    (set-face-attribute 'org-checkbox
                        nil
                        :background "#3F3F3F"
                        :foreground "#CC9393"
                        :box nil
                        )
    )

  ;; This requires the regex below to match the text to apply this face to
  (defface org-checkbox-done-text
    '((t (:foreground "#71696A")))
    "Face for the text part of a checked org-mode checkbox.")

  ;; From
  ;; https://jft.home.blog/2019/07/17/use-unicode-symbol-to-display-org-mode-checkboxes/
  ;; this is needed for the above face to work
  (font-lock-add-keywords
   'org-mode
   `(("^[ \t]*\\(?:[-+*]\\|[0-9]+[).]\\)[ \t]+\\(\\(?:\\[@\\(?:start:\\)?[0-9]+\\][ \t]*\\)?\\[\\(?:X\\|\\([0-9]+\\)/\\2\\)\\][^\n]*\n\\)"
      1 'org-checkbox-done-text prepend))
   'append)

  ;; Makes some things look nicer
  (setq org-pretty-entities t
        ;; show actually italicized text instead of /italicized text/
        org-hide-emphasis-markers t
        org-fontify-whole-heading-line t
        org-fontify-done-headline t
        org-fontify-quote-and-verse-blocks t
        )

  ;; Don't use bigger fonts for the headlines
  (setq zenburn-scale-org-headlines nil)

  (setq org-todo-keyword-faces
        '(
          ;; zenburn-red+2
          ("STARTED" . (:foreground "#ECB3B3" :weight bold))
          ;; zenburn-yellow
          ("WAITING" . (:foreground "#F0DFAF" :weight bold))
          ))

  ;; By default, org-store-link is SPC a o l and org-insert-link is , i l. Make
  ;; these both available under the major mode leader key (,)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "<" 'org-store-link)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode ">" 'org-insert-link)

  ;; Put helm-org-refile commands under , l (org-roam uses r)
  ;;
  ;; The m seems to be needed for the word rifle to be used as the name of the
  ;; key prefix, otherwise it just says prefix. See ~/.emacs.d/layers/+emacs/org/packages.el
  (spacemacs/declare-prefix-for-mode 'org-mode "ml" "rifle")
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "ll" 'helm-org-rifle)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "lk" 'helm-org-rifle-current-buffer)

  ;; helm-org integration
  ;; org-set-tags changed to org-set-tags-command, see https://github.com/emacs-helm/helm-org/issues/3
  (with-eval-after-load 'helm
    (add-to-list 'helm-completing-read-handlers-alist '(org-capture . helm-org-completing-read-tags))
    (add-to-list 'helm-completing-read-handlers-alist '(org-set-tags-command . helm-org-completing-read-tags))
    )

  ;; org-super-agenda layout - we need to set a custom agenda command because
  ;; org-super-agenda takes the items given to it by org-agenda-list or
  ;; org-todo-list etc. So to have both a week view with scheduled/deadline
  ;; tasks and then other todo items categorised, we need to run multiple agenda
  ;; commands
  (org-super-agenda-mode t)
  (setq org-agenda-custom-commands
        '(("u" "Super view"
           (
            (agenda "" (;; The default is week, but that has the problem that
                        ;; the same items appear in multiple days
                        (org-agenda-span 'day)
                        (org-super-agenda-groups
                         '(
                           (:discard
                            ;; Can't use variables or functions without some
                            ;; sort of escaping of data, which I don't know how
                            ;; to do
                            (:file-path "/home/dgraham/owncloud/org/[^/]*\.org$")
                            )
                           (:name "Today"
                                  :time-grid t
                                  :scheduled today
                                  :deadline today
                                  )
                           (:name "Overdue"
                                  :time-grid t
                                  :deadline past)
                           (:name "Re-schedule"
                                  :time-grid t
                                  :scheduled past)
                           (:name "Due Soon"
                                  :time-grid t
                                  :deadline future)
                           )))
                    ) ;; agenda
            (alltodo "" (
                         ;; Get rid of the default header "Global list of ..."
                         (org-agenda-overriding-header "")
                         (org-super-agenda-groups
                          '(
                            (:discard
                             ;; Can't use variables or functions without some
                             ;; sort of escaping of data, which I don't know how
                             ;; to do
                             (:file-path "/home/dgraham/owncloud/org/[^/]*\.org$")
                             )
                            (:name " Next "
                                   :and (
                                         :todo "NEXT"
                                         :not (:tag "someday")
                                         )
                                   )
                            (:name " Started "
                                   :and (
                                         :todo "STARTED"
                                         :not (:tag "someday")
                                         )
                                   )
                            (:name " Waiting "
                                   :and (
                                         :todo "WAITING"
                                         :not (:tag "someday")
                                         )
                                   )
                            (:name " Waiting (Someday)"
                                   :and (
                                         :todo "WAITING"
                                         :tag "someday"
                                         )
                                   )
                            ;; If you don't have this all other items will be
                            ;; put into a separate category
                            (:discard (:anything t))
                            )))
                     ) ;; alltodo
            ))) ;; org-agenda-custom-commands value
        )  ;; setq

  ;; Hide tags from the agenda view that match these tags
  ;; If you want to OR strings instead of \\| you can use:
  ;;  (regexp-opt '("tag1" "tag2" "tag3"))
  ;;(setq org-agenda-hide-tags-regexp (regexp-opt '("project" "question" "has_todo")))
  ;; Or just remove them all
  (setq org-agenda-remove-tags t)

  ;; Widen the category in the agenda views
  (setq org-agenda-prefix-format
        '((agenda . " %i %-20:c%?-12t% s")
          (todo . " %i %-20:c")
          (tags . " %i %-20:c")
          (search . " %i %-20:c")))


  ;; When storing and inserting links, use the existing ID (set by
  ;; org-id-get-create) as the link instead of the text of the headline
  (setq org-id-link-to-org-use-id 'use-existing)

  ;; Add an ID to every TODO, I don't exclude it from org-roam because I want
  ;; the two-way linking
  (advice-add 'org-insert-todo-heading :after #'org-id-get-create)

  ;; Not sure what the advice way of doing this is
  (add-hook 'org-capture-mode-hook
            #'org-id-get-create)

  ;; In combination with org-id-complete-link defined later, this allows
  ;; completion of headings with IDs when inserting a link
  (org-link-set-parameters "id"
                           :complete 'org-id-complete-link)

  ;; Define a new super group category for org-super-agenda and org-ql
  (org-super-agenda--def-auto-group project "their project name"
    :key-form (org-super-agenda--when-with-marker-buffer (org-super-agenda--get-marker item)
                (if (string= (buffer-name) "work.org")
                    ;; old project or one-off tasks or someday in work.org
                    (when (org-up-heading-safe) (org-get-heading 'notags 'notodo))
                  ;; new project in an org-roam node
                  (car (cdr (car (org-collect-keywords '("TITLE")))))
                  )))

  (org-add-link-type "outlook" 'org-outlook-open)

  (spacemacs/set-leader-keys-for-major-mode 'org-mode "/" 'dgraham/yank-link)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "@" 'dgraham/yank-link-href)

  (org-babel-do-load-languages
   'org-babel-load-languages (quote ((emacs-lisp . t)
                                     (sqlite . t)
                                     (python . t))))

  ;; If on Windows
  ;; Commented out as I didn't get babel SQL to work with in-built sqlite
  ;;(setq org-babel-sqlite3-command emacsql-sqlite-executable)
  ;;(setq shell-command-switch "/c")

  ) ;; dgraham/org-config


(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."
  ;; Disassociate .f files with Fortran mode
  ;; Could do this instead:
  ;;
  ;;   (setq auto-mode-alist (remove (rassoc 'fortran-mode auto-mode-alist) auto-mode-alist))
  ;;
  ;; But this relies on .f pattern being first as rassoc will return the
  ;; first match, while there is another match between .for files and
  ;; Fortran mode, so this is more specific
  (setq auto-mode-alist (remove '("\\.[fF]\\'" . fortran-mode) auto-mode-alist))
  (setq auto-mode-alist (append '(("\\.tt$" . tt-mode)) auto-mode-alist))
  (setq auto-mode-alist (append '(("\\.tt2$" . tt-mode)) auto-mode-alist))
  (setq auto-mode-alist (append '(("\\.t$" . perl-mode)) auto-mode-alist))

  ;; All my org config in one function
  (dgraham/org-config)

  ;; Avoid emacs prompting every time you visit a file where there is a
  ;; .dir-locals.el in the directory hierarchy
  (put 'projectile-tags-command 'safe-local-variable (lambda (xx) t))

  ;; Turn on colouring of parentheses and other brackets just for programming modes
  (add-hook 'prog-mode-hook 'rainbow-delimiters-mode)

  ;; Don't need to add tools from Homebrew onto exec-path or $PATH as it was
  ;; already on the $PATH when emacs was run

  ;; Get rid of "stty: standard input: Inappropriate ioctl for device"
  ;; errors when running shell-commnd by turning off reading ~/.mycshrc
  (setq shell-command-switch "-cf")

  (setq term-buffer-maximum-size 10000)

  (global-set-key (kbd "C-c e") 'eval-and-replace)
  (global-set-key (kbd "M-Q") 'unfill-paragraph)
  (global-set-key (kbd "C-M-Q") 'unfill-region)

  ;; For the cases where subword-mode isn't enabled or like in verilog-mode
  ;; underscore has been made a word char, allow jumping to a subword
  (spacemacs/set-leader-keys "jW" 'evil-avy-goto-subword-1)

  ;; When using WSL, open URLs in Windows browser
  (when (and (eq 'system-type 'gnu/linux)
             (getenv "WSLENV"))
    (let ((cmd-exe "/mnt/c/Windows/System32/cmd.exe")
          (cmd-args '("/c" "start")))
      (when (file-exists-p cmd-exe)
        (setq browse-url-generic-program  cmd-exe
              browse-url-generic-args     cmd-args
              browse-url-browser-function 'browse-url-generic))))

  ;; This requires dotspacemacs-auto-resume-layouts to be true
  (when (string= (system-name) "LT3BMVGK3")
    (add-hook 'persp-mode-hook
              (lambda ()
                (persp-switch "actions")))
    )

  ;; Add week numbers to the calendar
  ;; From https://stackoverflow.com/questions/21364948/how-to-align-the-calendar-with-week-number-as-the-intermonth-text
  (setq calendar-week-start-day 1)

  (setq calendar-intermonth-text
        '(propertize
          (format "%2d"
                  (car
                   (calendar-iso-from-absolute
                    (calendar-absolute-from-gregorian (list month day year)))))
          'font-lock-face 'font-lock-preprocessor-face))

  (setq calendar-intermonth-header
        (propertize "Wk" 'font-lock-face 'font-lock-preprocessor-face))

  ;; This will automatically change font size depending on which monitor emacs
  ;; is on
  ;; This interrupts me when I'm in a elisp debugging session
  ;;(add-hook 'window-size-change-functions (lambda (frame) (dgraham/adjust-font-size-based-on-display)))
  ;;(add-hook 'after-focus-change-function #'dgraham/adjust-font-size-based-on-display)

  ;; hunspell was installed manually as the v1.7.0 from chocolately has a bug,
  ;; see my journale from 2025-02-12. I downloaded the en_GB dictionaries from
  ;; https://cgit.freedesktop.org/libreoffice/dictionaries/plain/en/ and put
  ;; them in %USERPROFILE%/hunspell. I then set the WINDOWS environment variable
  ;; DICPATH to that directory. In a Windows PowerShell, do hunspell.exe -D
  ;; spelltest.txt to show that the SEARCH PATH has been modified and that the
  ;; en_GB dictionaries are loaded (you have to give a file to see that bit). I
  ;; set the environment variable LANG to en_GB.
  ;;
  ;; No need to set ispell-program-name (as hunspell is on Window's $PATH)or
  ;; ispell-dictionary (as $LANG is set). However, there's a bug in ispell.el
  ;; when parsing the output of hunspell, the path to the .aff file has single
  ;; backslashes as file path separators, which is file on Windows but elisp
  ;; interprets that as string escaping so let's define it ourselves. Note I've
  ;; used forward slashes, which works.
  (setq ispell-hunspell-dict-paths-alist '(("en_GB" "C:/Users/derek.graham/hunspell/en_GB.aff")))

  (use-package elsqlite
    :ensure t
    ;; Optional: Auto-open .db files in ELSQLite
    :config
    (elsqlite-enable-auto-open)
    ;; Optional: Evil mode keybindings
    (elsqlite-evil-setup)
    )

  (use-package vulpea
    :init
    ;; In init, setq is needed
    (setq vulpea-db-sync-directories (list org-roam-directory))
    ;; org-roam compatibility
    (setq vulpea-db-exclude-property "ROAM_EXCLUDE")
    (setq vulpea-buffer-alias-property "ROAM_ALIASES")
    :config
    (vulpea-db-autosync-mode +1)
    )

  (use-package vulpea-journal
    :after (vulpea vulpea-ui)
    :config
    (vulpea-journal-setup)
    :bind
    (
     ("<f5>" . vulpea-journal-previous)
     ("<f6>" . vulpea-journal-next)
     )
    )

  (require 'vulpea-capf)
  (add-hook 'org-mode-hook #'vulpea-capf-mode)

  (setq
   gpt-model 'claude-opus-5-5
   gpt-backend
   (gptel-make-anthropic-oauth "Claude-OAuth"
     :stream t
     :models '(claude-haiku-5-5 claude-sonnet-5-5 claude-opus-5-5)))

  (spacemacs/set-leader-keys-for-major-mode 'org-mode "rf" 'vulpea-find)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "ri" 'vulpea-insert)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "rb" 'vulpea-find-backlink)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "rj" 'vulpea-journal)

  (spacemacs/set-leader-keys-for-major-mode 'org-mode "rdg" 'vulpea-journal-today)
  (spacemacs/set-leader-keys-for-major-mode 'org-mode "rdd" 'vulpea-journal-date)

  ) ;; dotspacemacs/user-config

;; Make sure that clicking on the X button of the window doesn't close
;; emacs without a prompt
(defadvice handle-delete-frame (around my-handle-delete-frame-advice activate)
  "Ask for confirmation before deleting the last frame"
  (let ((frame   (posn-window (event-start event)))
        (numfrs  (length (frame-list))))
    (when (or (> numfrs 1) (y-or-n-p "Really exit Emacs? "))
      ad-do-it)))

(defun dgraham/copy-file-name-to-clipboard ()
  "Copy the current buffer file name to the clipboard."
  (interactive)
  (let ((filename (if (equal major-mode 'dired-mode)
                      default-directory
                    (buffer-file-name))))
    (when filename
      (kill-new filename)
      (message "Copied buffer file name '%s' to the clipboard." filename))))


;; From https://emacsredux.com/blog/2013/06/21/eval-and-replace/
(defun eval-and-replace ()
  "Replace the preceding sexp with its value."
  (interactive)
  (backward-kill-sexp)
  (condition-case nil
      (prin1 (eval (read (current-kill 0)))
             (current-buffer))
    (error (message "Invalid expression")
           (insert (current-kill 0)))))

(defun dgraham/insert-meeting-headline ()
  (interactive)
  (helm :sources
        ;; This is a macro to make building a source list for a file easier
        ;; (helm-source-in-file underneath)
        (helm-build-in-file-source
            ;; Name of source
            "Meetings"
            ;; The file where to get the strings, one per line
            (expand-file-name (f-join org-directory "ast/meeting_headlines.txt"))
          ;; What to do with the selected candidate(s)
          :action (helm-make-actions "Insert" (lambda (candidate) (insert candidate)))
          )
        )
  )

;; This is for yasnippet org-roam-daily-entry
(defun dgraham/select-meeting-headline ()
  (interactive)
  (helm :sources
        ;; This is a macro to make building a source list for a file easier
        ;; (helm-source-in-file underneath)
        (helm-build-in-file-source
            ;; Name of source
            "Meetings"
            ;; The file where to get the strings, one per line
            (expand-file-name (f-join org-directory "ast/meeting_headlines.txt"))
          ;; What to do with the selected candidate(s)
          :action (helm-make-actions "Select" (lambda (candidate) (concat "" candidate)))
          )
        )
  )

;; This is used in yasnippet org-roam-daily-entry
(defun dgraham/format-decoded-time (time)
  (let* (
         (hour (decoded-time-hour time))
         (min (decoded-time-minute time))
         )
    (format "%02d:%02d" hour min)
    )
  )

;; This function exists in the Windows version of Emacs, but since I'm running
;; this through WSL it's the Linux version of Emacs, which doesn't have this
;; command
;; https://github.com/microsoft/WSL/issues/3907
(when (and (eq 'system-type 'gnu/linux)
           (getenv "WSLENV"))

  (defun w32-shell-execute (operation document &optional parameters show-flag)
    (if (and operation (not (string= "open" operation)))
        (error "Don't know how to open %s" document)
      (call-process "/mnt/c/Windows/System32/cmd.exe" nil nil t "/c" "start" "\"\""
                    (concat ""
                            (replace-regexp-in-string "^/mnt/c/" "c:/" document)
                            "")
                    )
      )
    )
  )

;; https://github.com/novoid/dot-emacs/blob/master/config.org#links-to-outlook-entities
(defun org-outlook-open (id)
  "Open the Outlook item identified by ID.  ID should be an Outlook GUID."
  ;; See my definition of this function above

  ;; You need to register outlook URL protocol handler in Windows, see
  ;; /mnt/c/Users/derek.graham/Documents/register_outlook_url_protocol.reg,
  ;; taken from
  ;; https://webcache.googleusercontent.com/search?q=cache:KFY1If26XpcJ:https://it.knightnet.org.uk/2014/06/outlook-2013-url-protocol-handler.html&cd=1&hl=en&ct=clnk&gl=uk&client=firefox-b-d]
  (w32-shell-execute "open" (concat "outlook:" id))
  ;; If this doesn't work then we'll need to call Outlook directly
  ;;(w32-shell-execute "open"
  ;;                   "C:\Program Files\Microsoft Office\root\Office16\OUTLOOK.EXE"
  ;;                   (concat "/select " "outlook:" id))
  )

;; https://emacs.stackexchange.com/questions/63037/fast-way-to-copy-a-link-at-point-in-org-mode
;; This copies the org syntax for the link including the square brackets
(defun dgraham/yank-link ()
  (interactive)
  (let* ((context (org-element-context))
         (type (org-element-type context))
         (beg (org-element-property :begin context))
         (end (org-element-property :end context)))
    (when (eq type 'link)
      (copy-region-as-kill beg end))))

;; I created this to get the href
(defun dgraham/yank-link-href ()
  (interactive)
  (let* ((context (org-element-context))
         (type (org-element-type context))
         )
    (when (eq type 'link)
      (kill-new (org-element-property :raw-link context)))))

;; See https://emacs.stackexchange.com/questions/12391/insert-org-id-link-at-point-via-outline-path-completion
;;
;; This allows you to get completion on linking to headings (e.g. TODOs) with
;; IDs
(defun org-id-complete-link (&optional arg)
  "Create an id: link using completion"
  (concat "id:"
          (org-id-get-with-outline-path-completion)))

;; See https://emacs.stackexchange.com/questions/60690/change-font-size-globally-with-a-shortcut
;; focus-in-hook is obsolete, so I changed it
(defun dgraham/change-font-size (new-size)
  "Change the font size to the given value"
  (interactive "nNew font size: ")
  (set-face-attribute 'default nil :height (* 10 new-size))
  )

(defun dgraham/adjust-font-size-based-on-display ()
  (interactive)
  (let ((display-width (nth 3 (assq 'geometry (frame-monitor-attributes))))
        )
    (dgraham/change-font-size
     (cond ((<= display-width 1920) 12) ;; = Work laptop
           ((<= display-width 2560) 12) ;; UWHD
           ((<= display-width 4096) 10) ;; = my and work monitor
           )
     )
    )
  )

;; Used in org-capture template
;; E.g. (dgraham/format-string-from-prompt "%G-W%V")
(defun dgraham/format-time-string-from-prompt (string)
  "Pass a string that format-string understands but based upon the
date the user provides."
  (format-time-string string (org-read-date nil 'totime nil "Review date: "))
  )

(defun dgraham/org-capture-target-for-weekly-review ()
  (let* (
         (review-date (org-read-date nil 'totime nil "Review date: "))
         ;; %G is the ISO week year as there can be some seemingly odd
         ;; situations where the ISO week number doesn't match the Gregorian
         ;; date.
         (review-date-string (format-time-string "/reviews/%G/%G-W%V-weekly_review.org" review-date))
         )
    ;; time-prompt isn't recognised and neither is C-1 to org-capture, looking
    ;; at the source code, it uses this, but doesn't work either. However, I use
    ;; it in the template file to get the review date not the current date.
    (setq org-overriding-default-time review-date)
    (concat org-roam-directory review-date-string)
    )
  )

(require 'ansi-color)
(defun dgraham/display-ansi-colors ()
  (interactive)
  (ansi-color-apply-on-region (point-min) (point-max)))

;; It is the opposite of fill-paragraph
;; See https://emacs.stackexchange.com/a/2608
(defun unfill-paragraph ()
  "Takes a multi-line paragraph and makes it into a single line of text."
  (interactive)
  (let ((fill-column (point-max)))
    (fill-paragraph nil)))

;; See https://www.emacswiki.org/emacs/UnfillRegion
(defun unfill-region (beg end)
  "Unfill the region, joining text paragraphs into a single
    logical line.  This is useful, e.g., for use with
    `visual-line-mode'."
  (interactive "*r")
  (let ((fill-column (point-max)))
    (fill-region beg end)))


(defun dgraham/vulpea-target-for-work-person ()
  '(:file-name "ast/${timestamp}_${slug}.org")
  )

(defun dgraham/vulpea-template-for-work-person ()
  '(
    :tags ("person")
    :head "#+category: person"
    :properties (("CREATED" . "%<[%Y-%m-%d]>"))
    :body "\n * Questions\n"
    )
  )

;; Do not write anything past this comment. This is where Emacs will
;; auto-generate custom variable definitions.
(defun dotspacemacs/emacs-custom-settings ()
  "Emacs custom settings.
This is an auto-generated function, do not modify its content directly, use
Emacs customize menu instead.
This function is called at the very end of Spacemacs initialization."
  (custom-set-variables
   ;; custom-set-variables was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(evil-want-Y-yank-to-eol nil)
   '(helm-buffer-max-length nil)
   '(helm-descbinds-disable-which-key nil)
   '(ispell-dictionary "en_GB")
   '(org-format-latex-options
     '(:foreground default :background default :scale 1.2 :html-foreground "Black" :html-background "Transparent" :html-scale 1.0 :matchers
                   ("begin" "$1" "$" "$$" "\\(" "\\[")))
   '(org-transclusion-exclude-elements '(property-drawer keyword))
   '(org-transclusion-extensions
     '(org-transclusion-src-lines org-transclusion-font-lock org-transclusion-indent-mode))
   '(safe-local-variable-values '((org-confirm-babel-evaluate)))
   '(verilog-indent-level 2)
   '(verilog-indent-level-behavioral 2)
   '(verilog-indent-level-declaration 2)
   '(verilog-indent-level-module 2)
   '(writeroom-width 90))
  (custom-set-faces
   ;; custom-set-faces was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(highlight-parentheses-highlight ((nil (:weight ultra-bold))) t)
   '(org-transclusion-fringe ((t (:foreground "magenta"))))
   '(org-transclusion-source-fringe ((t (:foreground "gold")))))

  )
