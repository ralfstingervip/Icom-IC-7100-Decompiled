; ============================================================================
; Function: sub_1272
; Address:  0x00001272 - 0x00001292 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0x0000154A (sub_1452) [Code_Near_Call]
;   <- 0x00001622 (sub_1452) [Code_Near_Call]
;   <- 0x000016C6 (sub_1674) [Code_Near_Call]
; Callees (1):
;   -> 0x00001200 (sub_1200) [Code_Near_Call]
; ============================================================================

sub_1272:
  ; XREF IN: 0x0000154A(Code_Near_Call), 0x00001622(Code_Near_Call), 0x000016C6(Code_Near_Call)
  00001272  F845              mov.b   #0x45, r0l ; 'E'
  00001274  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  00001278  F852              mov.b   #0x52, r0l ; 'R'
  0000127A  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  0000127E  F852              mov.b   #0x52, r0l ; 'R'
  00001280  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  00001284  F84F              mov.b   #0x4F, r0l ; 'O'
  00001286  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  0000128A  F852              mov.b   #0x52, r0l ; 'R'
  0000128C  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
loc_1290:
  ; XREF IN: 0x00001290(Code_Near_Jump)
  00001290  40FE              bra     loc_1290:8  ; XREF OUT: 0x00001290:loc_1290
