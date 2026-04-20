" ============================================================
" 基本設定
" ============================================================
set encoding=utf-8          " 文字コード
set fileencoding=utf-8
set nobackup                " バックアップファイルを作らない
set noswapfile              " スワップファイルを作らない
set autoread                " 外部変更を自動リロード
set hidden                  " 未保存でもバッファ切り替え可
set backspace=indent,eol,start  " バックスペースを自由に

" ============================================================
" 表示
" ============================================================
set number                  " 行番号を表示
set cursorline              " カーソル行をハイライト
set showmatch               " 対応する括弧をハイライト
set wrap                    " 長い行を折り返し表示
set scrolloff=5             " カーソル上下に余白を確保
set signcolumn=yes          " サインカラムを常に表示
set laststatus=2            " ステータスラインを常に表示
set showcmd                 " 入力中のコマンドを表示
set wildmenu                " コマンド補完を強化

" ============================================================
" インデント
" ============================================================
set expandtab               " タブをスペースに変換
set tabstop=2               " タブ幅
set shiftwidth=2            " インデント幅
set softtabstop=2
set autoindent
set smartindent

" ============================================================
" 検索
" ============================================================
set ignorecase              " 大文字小文字を無視
set smartcase               " 大文字を含む場合は区別
set incsearch               " インクリメンタルサーチ
set hlsearch                " 検索結果をハイライト
" Esc 2回でハイライト解除
nnoremap <Esc><Esc> :nohlsearch<CR>

" ============================================================
" マウス
" ============================================================
set mouse=a                 " 全モードでマウスを有効化

" ============================================================
" クリップボード連携
" ============================================================
if has('clipboard')
  set clipboard=unnamed,unnamedplus  " システムクリップボードと連携
endif

" ============================================================
" キーマップ
" ============================================================
" リーダーキーをスペースに
let mapleader = "\<Space>"

" jj で Insert モードを抜ける
inoremap jj <Esc>

" Ctrl+s で保存
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>

" バッファ移動
nnoremap <Leader>n :bnext<CR>
nnoremap <Leader>p :bprev<CR>

" 行頭・行末移動を直感的に
nnoremap H ^
nnoremap L $

" ビジュアルモードで選択中に y でクリップボードへコピー
vnoremap y "+y

" p でクリップボードから貼り付け
nnoremap <Leader>p "+p
nnoremap <Leader>P "+P
