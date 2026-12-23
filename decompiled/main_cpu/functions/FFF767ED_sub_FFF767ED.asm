; ============================================================================
; Function: sub_FFF767ED
; Address:  0xFFF767ED - 0xFFF767FF (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7694D (sub_FFF76841) [Code_Near_Call]
; ============================================================================

sub_FFF767ED:
  ; XREF IN: 0xFFF7694D(Code_Near_Call)
  FFF767ED  EF14              mov.l   r1, r4
  FFF767EF  0F                bra.s   loc_FFF767F6  ; XREF OUT: 0xFFF767F6:loc_FFF767F6
loc_FFF767F0:
  ; XREF IN: 0xFFF767FA(Code_Near_Jump)
  FFF767F0  4725              cmp     r2, r5
  FFF767F2  220A              bgeu.b  loc_FFF767FC  ; XREF OUT: 0xFFF767FC:loc_FFF767FC
  FFF767F4  6284              add     #8, r4
loc_FFF767F6:
  ; XREF IN: 0xFFF767EF(Code_Near_Jump)
  FFF767F6  EC45              mov.l   [r4], r5
  FFF767F8  6105              cmp     #0, r5
  FFF767FA  21F6              bne.b   loc_FFF767F0  ; XREF OUT: 0xFFF767F0:loc_FFF767F0
loc_FFF767FC:
  ; XREF IN: 0xFFF767F2(Code_Near_Jump)
  FFF767FC  EF41              mov.l   r4, r1
  FFF767FE  02                rts
