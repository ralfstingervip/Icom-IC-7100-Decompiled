; ============================================================================
; Function: sub_FFF6F1A8
; Address:  0xFFF6F1A8 - 0xFFF6F1C6 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6ED7E (sub_FFF6ED05) [Code_Near_Call]
; ============================================================================

sub_FFF6F1A8:
  ; XREF IN: 0xFFF6ED7E(Code_Near_Call)
  FFF6F1A8  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF6F1AE  FB32E0270000      mov.l   #byte_27E0, r3  ; XREF OUT: 0x000027E0:byte_27E0
  FFF6F1B4  E043              mov.l   [r4], [r3]
  FFF6F1B6  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF6F1BC  B245              movu.b  8[r4], r5
  FFF6F1BE  3C3500            mov.b   #0, 5[r3]
  FFF6F1C1  64F5              and     #0Fh, r5
  FFF6F1C3  8135              mov.b   r5, 4[r3]
  FFF6F1C5  02                rts
