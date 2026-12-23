; ============================================================================
; Function: sub_FFF73E6E
; Address:  0xFFF73E6E - 0xFFF73E8F (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF74165 (sub_FFF73FA3) [Code_Near_Call]
;   <- 0xFFF74C4A (sub_FFF74BA4) [Code_Near_Call]
; ============================================================================

sub_FFF73E6E:
  ; XREF IN: 0xFFF74165(Code_Near_Call), 0xFFF74C4A(Code_Near_Call)
  FFF73E6E  EF13              mov.l   r1, r3
  FFF73E70  6605              mov.l   #0, r5
  FFF73E72  71120B            add     #0Bh, r1, r2
  FFF73E75  2E13              bra.b   loc_FFF73E88  ; XREF OUT: 0xFFF73E88:loc_FFF73E88
loc_FFF73E77:
  ; XREF IN: 0xFFF73E8C(Code_Near_Jump)
  FFF73E77  6605              mov.l   #0, r5
  FFF73E79  7C01              btst    #0, r1
  FFF73E7B  14                beq.s   loc_FFF73E7F  ; XREF OUT: 0xFFF73E7F:loc_FFF73E7F
  FFF73E7C  754580            mov.l   #-80h, r5
loc_FFF73E7F:
  ; XREF IN: 0xFFF73E7B(Code_Near_Jump)
  FFF73E7F  6A11              shar    #1, r1
  FFF73E81  FD3834            movu.b  [r3+], r4
  FFF73E84  4B15              add     r1, r5
  FFF73E86  4B45              add     r4, r5
loc_FFF73E88:
  ; XREF IN: 0xFFF73E75(Code_Near_Jump)
  FFF73E88  5B51              movu.b  r5, r1
  FFF73E8A  4723              cmp     r2, r3
  FFF73E8C  23EB              bltu.b  loc_FFF73E77  ; XREF OUT: 0xFFF73E77:loc_FFF73E77
  FFF73E8E  02                rts
