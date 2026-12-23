; ============================================================================
; Function: sub_FFF14ACF
; Address:  0xFFF14ACF - 0xFFF14AEA (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF14AF2 (sub_FFF14AEA) [Code_Near_Call]
;   <- 0xFFF32A7C (sub_FFF329EA) [Code_Near_Call]
; ============================================================================

sub_FFF14ACF:
  ; XREF IN: 0xFFF14AF2(Code_Near_Call), 0xFFF32A7C(Code_Near_Call)
  FFF14ACF  FB42A7C30000      mov.l   #byte_C3A7, r4  ; XREF OUT: 0x0000C3A7:byte_C3A7
  FFF14AD5  5845              movu.b  [r4], r5
  FFF14AD7  75412B            mov.l   #2Bh, r1 ; '+'
  FFF14ADA  6105              cmp     #0, r5
  FFF14ADC  14                beq.s   loc_FFF14AE0  ; XREF OUT: 0xFFF14AE0:loc_FFF14AE0
  FFF14ADD  754124            mov.l   #24h, r1 ; '$'
loc_FFF14AE0:
  ; XREF IN: 0xFFF14ADC(Code_Near_Jump)
  FFF14AE0  B0C5              movu.b  2[r4], r5
  FFF14AE2  6105              cmp     #0, r5
  FFF14AE4  13                beq.s   loc_FFF14AE7  ; XREF OUT: 0xFFF14AE7:loc_FFF14AE7
  FFF14AE5  6081              sub     #8, r1
loc_FFF14AE7:
  ; XREF IN: 0xFFF14AE4(Code_Near_Jump)
  FFF14AE7  5B11              movu.b  r1, r1
  FFF14AE9  02                rts
