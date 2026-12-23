; ============================================================================
; Function: sub_FFF50579
; Address:  0xFFF50579 - 0xFFF505AE (size=62 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF28D39 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28EFA (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29067 (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF45471 (sub_FFF45471) [Code_Near_Call]
;   -> 0xFFF45D76 (sub_FFF45D76) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF50579..0xFFF505AE ---
sub_FFF50579:
  ; XREF IN: 0xFFF28D39(Code_Near_Call), 0xFFF28EFA(Code_Near_Call), 0xFFF29067(Code_Near_Call)
  FFF50579  05F84EFF          bsr.a   sub_FFF45471  ; XREF OUT: 0xFFF45471:sub_FFF45471
  FFF5057D  FB32DEE90000      mov.l   #byte_E9DE, r3  ; XREF OUT: 0x0000E9DE:byte_E9DE
  FFF50583  C331              mov.b   r1, [r3]
  FFF50585  05F157FF          bsr.a   sub_FFF45D76  ; XREF OUT: 0xFFF45D76:sub_FFF45D76
  FFF50589  6101              cmp     #0, r1
  FFF5058B  2122              bne.b   loc_FFF505AD  ; XREF OUT: 0xFFF505AD:loc_FFF505AD
  FFF5058D  FB32DEE90000      mov.l   #byte_E9DE, r3  ; XREF OUT: 0x0000E9DE:byte_E9DE
  FFF50593  5835              movu.b  [r3], r5
  FFF50595  6115              cmp     #1, r5
  FFF50597  2116              bne.b   loc_FFF505AD  ; XREF OUT: 0xFFF505AD:loc_FFF505AD
  FFF50599  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF5059F  B44D              movu.b  11h[r4], r5
  FFF505A1  75557D            cmp     #7Dh, r5 ; '}'
  FFF505A4  2909              blt.b   loc_FFF505AD  ; XREF OUT: 0xFFF505AD:loc_FFF505AD
  FFF505A6  F83400            mov.b   #0, [r3]
  FFF505A9  04DF4EFF          bra.a   loc_FFF45488  ; XREF OUT: 0xFFF45488:loc_FFF45488
loc_FFF505AD:
  ; XREF IN: 0xFFF5058B(Code_Near_Jump), 0xFFF50597(Code_Near_Jump), 0xFFF505A4(Code_Near_Jump)
  FFF505AD  02                rts
; --- Chunk 0xFFF45488..0xFFF45491 ---
loc_FFF45488:
  ; XREF IN: 0xFFF505A9(Code_Near_Jump)
  FFF45488  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF4548E  F058              bclr    #0, [r5].b
  FFF45490  02                rts
