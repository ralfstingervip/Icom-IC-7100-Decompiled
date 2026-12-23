; ============================================================================
; Function: sub_FFF1B42F
; Address:  0xFFF1B42F - 0xFFF1B444 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF039FA (sub_FFF039D9) [Code_Near_Call]
; ============================================================================

sub_FFF1B42F:
  ; XREF IN: 0xFFF039FA(Code_Near_Call)
  FFF1B42F  EF14              mov.l   r1, r4
  FFF1B431  4B21              add     r2, r1
  FFF1B433  08                bra.s   loc_FFF1B43B  ; XREF OUT: 0xFFF1B43B:loc_FFF1B43B
loc_FFF1B434:
  ; XREF IN: 0xFFF1B43F(Code_Near_Jump)
  FFF1B434  FD3935            movu.w  [r3+], r5
  FFF1B437  6014              sub     #1, r4
  FFF1B439  4B51              add     r5, r1
loc_FFF1B43B:
  ; XREF IN: 0xFFF1B433(Code_Near_Jump)
  FFF1B43B  5F44              movu.w  r4, r4
  FFF1B43D  6104              cmp     #0, r4
  FFF1B43F  21F5              bne.b   loc_FFF1B434  ; XREF OUT: 0xFFF1B434:loc_FFF1B434
  FFF1B441  5F11              movu.w  r1, r1
  FFF1B443  02                rts
