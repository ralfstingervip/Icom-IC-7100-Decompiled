; ============================================================================
; Function: sub_FFF4EE03
; Address:  0xFFF4EE03 - 0xFFF4EE0F (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECD8 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4DCB9 (sub_FFF4DCB9) [Code_Near_Call]
;   -> 0xFFF4A252 (sub_FFF4A252) [Code_Near_Jump]
; ============================================================================

sub_FFF4EE03:
  ; XREF IN: 0xFFF4ECD8(Code_Near_Call)
  FFF4EE03  05B6EEFF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF4EE07  6101              cmp     #0, r1
  FFF4EE09  1D                bne.s   loc_FFF4EE0E  ; XREF OUT: 0xFFF4EE0E:loc_FFF4EE0E
  FFF4EE0A  0448B4FF          bra.a   sub_FFF4A252  ; XREF OUT: 0xFFF4A252:sub_FFF4A252
loc_FFF4EE0E:
  ; XREF IN: 0xFFF4EE09(Code_Near_Jump)
  FFF4EE0E  02                rts
