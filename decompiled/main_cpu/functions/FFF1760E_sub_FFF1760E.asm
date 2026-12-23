; ============================================================================
; Function: sub_FFF1760E
; Address:  0xFFF1760E - 0xFFF17626 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17571 (sub_FFF1754D) [Code_Near_Call]
;   <- 0xFFF175D2 (sub_FFF175AE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF022D5 (sub_FFF022D5) [Code_Near_Call]
;   -> 0xFFF022D5 (sub_FFF022D5) [Code_Near_Jump]
; ============================================================================

sub_FFF1760E:
  ; XREF IN: 0xFFF17571(Code_Near_Call), 0xFFF175D2(Code_Near_Call)
  FFF1760E  6040              sub     #4, sp
  FFF17610  D301              mov.w   r1, 4+var_4[sp]
  FFF17612  5801              movu.b  4+var_4[sp], r1
  FFF17614  05C1ACFE          bsr.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
  FFF17618  6101              cmp     #0, r1
  FFF1761A  19                bne.s   loc_FFF17623  ; XREF OUT: 0xFFF17623:loc_FFF17623
  FFF1761B  B009              movu.b  4+var_3[sp], r1
  FFF1761D  6240              add     #4, sp
  FFF1761F  04B6ACFE          bra.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
loc_FFF17623:
  ; XREF IN: 0xFFF1761A(Code_Near_Jump)
  FFF17623  6240              add     #4, sp
  FFF17625  02                rts
