; ============================================================================
; Function: sub_FFF014CA
; Address:  0xFFF014CA - 0xFFF014EC (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00F1D (sub_FFF00EF7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF008F4 (sub_FFF008F4) [Code_Near_Jump]
; ============================================================================

sub_FFF014CA:
  ; XREF IN: 0xFFF00F1D(Code_Near_Call)
  FFF014CA  5B11              movu.b  r1, r1
  FFF014CC  FB32B1350100      mov.l   #byte_135B1, r3  ; XREF OUT: 0x000135B1:byte_135B1
  FFF014D2  4B13              add     r1, r3
  FFF014D4  7135FF            add     #-1, r3, r5
  FFF014D7  5852              movu.b  [r5], r2
  FFF014D9  7C22              btst    #2, r2
  FFF014DB  2010              beq.b   loc_FFF014EB  ; XREF OUT: 0xFFF014EB:loc_FFF014EB
  FFF014DD  7A22              bclr    #2, r2
  FFF014DF  5B24              movu.b  r2, r4
  FFF014E1  FD2432            mov.b   r2, [-r3]
  FFF014E4  6104              cmp     #0, r4
  FFF014E6  1D                bne.s   loc_FFF014EB  ; XREF OUT: 0xFFF014EB:loc_FFF014EB
  FFF014E7  040DF4FF          bra.a   sub_FFF008F4  ; XREF OUT: 0xFFF008F4:sub_FFF008F4
loc_FFF014EB:
  ; XREF IN: 0xFFF014DB(Code_Near_Jump), 0xFFF014E6(Code_Near_Jump)
  FFF014EB  02                rts
