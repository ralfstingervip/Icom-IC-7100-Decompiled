; ============================================================================
; Function: sub_FFF014A6
; Address:  0xFFF014A6 - 0xFFF014CA (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00DC8 (sub_FFF00DC2) [Code_Near_Jump]
;   <- 0xFFF00EEF (sub_FFF00EC7) [Code_Near_Call]
; ============================================================================

sub_FFF014A6:
  ; XREF IN: 0xFFF00DC8(Code_Near_Jump), 0xFFF00EEF(Code_Near_Call)
  FFF014A6  B113              movu.b  4[r1], r3
  FFF014A8  7553FF            cmp     #-1, r3
  FFF014AB  201E              beq.b   loc_FFF014C9  ; XREF OUT: 0xFFF014C9:loc_FFF014C9
  FFF014AD  451305            cmp     5[r1], r3
  FFF014B0  2019              beq.b   loc_FFF014C9  ; XREF OUT: 0xFFF014C9:loc_FFF014C9
  FFF014B2  EC15              mov.l   [r1], r5
  FFF014B4  4B35              add     r3, r5
  FFF014B6  C45104            mov.b   [r5], 4[r1]
  FFF014B9  EC15              mov.l   [r1], r5
  FFF014BB  4B35              add     r3, r5
  FFF014BD  F854FF            mov.b   #-1, [r5]
  FFF014C0  EC14              mov.l   [r1], r4
  FFF014C2  491405            add     5[r1], r4
  FFF014C5  C343              mov.b   r3, [r4]
  FFF014C7  811B              mov.b   r3, 5[r1]
loc_FFF014C9:
  ; XREF IN: 0xFFF014AB(Code_Near_Jump), 0xFFF014B0(Code_Near_Jump)
  FFF014C9  02                rts
