; ============================================================================
; Function: sub_4310
; Address:  0x00004310 - 0x0000434E (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x000063F4 (App_Vec_000_Reset) [Code_Near_Call]
; ============================================================================

sub_4310:
  ; XREF IN: 0x000063F4(Code_Near_Call)
  00004310  1888              sub.b   r0l, r0l
  00004312  38E0              mov.b   r0l, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00004314  F8E8              mov.b   #0xE8, r0l
  00004316  38F0              mov.b   r0l, @0xFFFFFFF0:8  ; XREF OUT: 0xFFFFFFF0
  00004318  F89D              mov.b   #0x9D, r0l
  0000431A  38E1              mov.b   r0l, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  0000431C  F880              mov.b   #0x80, r0l
  0000431E  38F1              mov.b   r0l, @0xFFFFFFF1:8  ; XREF OUT: 0xFFFFFFF1
  00004320  38E2              mov.b   r0l, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004322  F83F              mov.b   #0x3F, r0l ; '?'
  00004324  38F2              mov.b   r0l, @0xFFFFFFF2:8  ; XREF OUT: 0xFFFFFFF2
  00004326  38E4              mov.b   r0l, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004328  1888              sub.b   r0l, r0l
  0000432A  38F4              mov.b   r0l, @0xFFFFFFF4:8  ; XREF OUT: 0xFFFFFFF4
  0000432C  F8C0              mov.b   #0xC0, r0l
  0000432E  38E5              mov.b   r0l, @0xFFFFFFE5:8  ; XREF OUT: 0xFFFFFFE5
  00004330  F840              mov.b   #0x40, r0l ; '@'
  00004332  38F5              mov.b   r0l, @0xFFFFFFF5:8  ; XREF OUT: 0xFFFFFFF5
  00004334  1888              sub.b   r0l, r0l
  00004336  38E7              mov.b   r0l, @0xFFFFFFE7:8  ; XREF OUT: 0xFFFFFFE7
  00004338  38F7              mov.b   r0l, @0xFFFFFFF7:8  ; XREF OUT: 0xFFFFFFF7
  0000433A  38E9              mov.b   r0l, @0xFFFFFFE9:8  ; XREF OUT: 0xFFFFFFE9
  0000433C  38F9              mov.b   r0l, @0xFFFFFFF9:8  ; XREF OUT: 0xFFFFFFF9
  0000433E  F8F1              mov.b   #0xF1, r0l
  00004340  38EA              mov.b   r0l, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
  00004342  F830              mov.b   #0x30, r0l ; '0'
  00004344  38FA              mov.b   r0l, @0xFFFFFFFA:8  ; XREF OUT: 0xFFFFFFFA
  00004346  1888              sub.b   r0l, r0l
  00004348  38EC              mov.b   r0l, @0xFFFFFFEC:8  ; XREF OUT: 0xFFFFFFEC
  0000434A  38FC              mov.b   r0l, @0xFFFFFFFC:8  ; XREF OUT: 0xFFFFFFFC
  0000434C  5470              rts
