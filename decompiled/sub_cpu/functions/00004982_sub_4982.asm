; ============================================================================
; Function: sub_4982
; Address:  0x00004982 - 0x000049B6 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0x0000462C (sub_455C) [Code_Near_Call]
; Callees (1):
;   -> 0x00004648 (sub_4648) [Code_Near_Call]
; ============================================================================

sub_4982:
  ; XREF IN: 0x0000462C(Code_Near_Call)
  00004982  6DF2              push.w  r2
  00004984  FA01              mov.b   #1, r2l
  00004986  6A08E26A          mov.b   @0xFFFFE26A:16, r0l  ; XREF OUT: 0xFFFFE26A
  0000498A  A8FB              cmp.b   #0xFB, r0l
  0000498C  470C              beq     loc_499A:8  ; XREF OUT: 0x0000499A:loc_499A
  0000498E  A8FC              cmp.b   #0xFC, r0l
  00004990  461E              bne     loc_49B0:8  ; XREF OUT: 0x000049B0:loc_49B0
  00004992  FA04              mov.b   #4, r2l
  00004994  5E004648          jsr     sub_4648:24  ; XREF OUT: 0x00004648:sub_4648
  00004998  4016              bra     loc_49B0:8  ; XREF OUT: 0x000049B0:loc_49B0
loc_499A:
  ; XREF IN: 0x0000498C(Code_Near_Jump)
  0000499A  6A08E26B          mov.b   @0xFFFFE26B:16, r0l  ; XREF OUT: 0xFFFFE26B
  0000499E  A801              cmp.b   #1, r0l
  000049A0  4604              bne     loc_49A6:8  ; XREF OUT: 0x000049A6:loc_49A6
  000049A2  FA02              mov.b   #2, r2l
  000049A4  400A              bra     loc_49B0:8  ; XREF OUT: 0x000049B0:loc_49B0
loc_49A6:
  ; XREF IN: 0x000049A0(Code_Near_Jump)
  000049A6  6A08E26B          mov.b   @0xFFFFE26B:16, r0l  ; XREF OUT: 0xFFFFE26B
  000049AA  A802              cmp.b   #2, r0l
  000049AC  4602              bne     loc_49B0:8  ; XREF OUT: 0x000049B0:loc_49B0
  000049AE  FA03              mov.b   #3, r2l
loc_49B0:
  ; XREF IN: 0x00004990(Code_Near_Jump), 0x00004998(Code_Near_Jump), 0x000049A4(Code_Near_Jump), 0x000049AC(Code_Near_Jump)
  000049B0  0CA8              mov.b   r2l, r0l
  000049B2  6D72              pop.w   r2
  000049B4  5470              rts
