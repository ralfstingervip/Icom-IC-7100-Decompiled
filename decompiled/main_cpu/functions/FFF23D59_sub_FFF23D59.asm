; ============================================================================
; Function: sub_FFF23D59
; Address:  0xFFF23D59 - 0xFFF23D77 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23D4A (sub_FFF23D4A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF15DD7 (sub_FFF15DD7) [Code_Near_Call]
;   -> 0xFFF16F66 (sub_FFF16F66) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF23D59:
  ; XREF IN: 0xFFF23D4A(Code_Near_Call)
  FFF23D59  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23D5F  B0C5              movu.b  2[r4], r5
  FFF23D61  6105              cmp     #0, r5
  FFF23D63  1E                bne.s   loc_FFF23D69  ; XREF OUT: 0xFFF23D69:loc_FFF23D69
  FFF23D64  057320FF          bsr.a   sub_FFF15DD7  ; XREF OUT: 0xFFF15DD7:sub_FFF15DD7
  FFF23D68  0D                bra.s   loc_FFF23D6D  ; XREF OUT: 0xFFF23D6D:loc_FFF23D6D
loc_FFF23D69:
  ; XREF IN: 0xFFF23D63(Code_Near_Jump)
  FFF23D69  05FD31FF          bsr.a   sub_FFF16F66  ; XREF OUT: 0xFFF16F66:sub_FFF16F66
loc_FFF23D6D:
  ; XREF IN: 0xFFF23D68(Code_Near_Jump)
  FFF23D6D  6611              mov.l   #1, r1
  FFF23D6F  051808FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF23D73  0495A002          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
