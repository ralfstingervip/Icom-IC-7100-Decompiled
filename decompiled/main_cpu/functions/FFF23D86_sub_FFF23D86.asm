; ============================================================================
; Function: sub_FFF23D86
; Address:  0xFFF23D86 - 0xFFF23DA8 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23D77 (sub_FFF23D77) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF15D58 (sub_FFF15D58) [Code_Near_Call]
;   -> 0xFFF16EA9 (sub_FFF16EA9) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF23D86:
  ; XREF IN: 0xFFF23D77(Code_Near_Call)
  FFF23D86  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23D8C  B0C5              movu.b  2[r4], r5
  FFF23D8E  6105              cmp     #0, r5
  FFF23D90  18                bne.s   loc_FFF23D98  ; XREF OUT: 0xFFF23D98:loc_FFF23D98
  FFF23D91  6611              mov.l   #1, r1
  FFF23D93  05C51FFF          bsr.a   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
  FFF23D97  0F                bra.s   loc_FFF23D9E  ; XREF OUT: 0xFFF23D9E:loc_FFF23D9E
loc_FFF23D98:
  ; XREF IN: 0xFFF23D90(Code_Near_Jump)
  FFF23D98  6601              mov.l   #0, r1
  FFF23D9A  050F31FF          bsr.a   sub_FFF16EA9  ; XREF OUT: 0xFFF16EA9:sub_FFF16EA9
loc_FFF23D9E:
  ; XREF IN: 0xFFF23D97(Code_Near_Jump)
  FFF23D9E  6611              mov.l   #1, r1
  FFF23DA0  05E707FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF23DA4  0464A002          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
