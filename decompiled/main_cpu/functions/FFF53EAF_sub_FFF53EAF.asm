; ============================================================================
; Function: sub_FFF53EAF
; Address:  0xFFF53EAF - 0xFFF53EC5 (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF342BF (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF34806 (sub_FFF347FE) [Code_Near_Call]
;   <- 0xFFF34820 (sub_FFF34818) [Code_Near_Call]
;   <- 0xFFF5410D (sub_FFF540EE) [Code_Near_Jump]
; ============================================================================

sub_FFF53EAF:
  ; XREF IN: 0xFFF342BF(Code_Near_Call), 0xFFF34806(Code_Near_Call), 0xFFF34820(Code_Near_Call), 0xFFF5410D(Code_Near_Jump)
  FFF53EAF  FB52C0F10000      mov.l   #byte_F1C0, r5  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF53EB5  5B11              movu.b  r1, r1
  FFF53EB7  FEC154            movu.b  [r1, r5], r4
  FFF53EBA  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53EC0  CB549305          mov.b   r4, 593h[r5]
  FFF53EC4  02                rts
