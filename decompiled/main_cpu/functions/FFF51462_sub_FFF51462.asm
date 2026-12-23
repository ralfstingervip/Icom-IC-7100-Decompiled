; ============================================================================
; Function: sub_FFF51462
; Address:  0xFFF51462 - 0xFFF5146C (size=10 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3420D (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF3422D (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF3B978 (sub_FFF3B96C) [Code_Near_Call]
;   <- 0xFFF5110C (sub_FFF510FC) [Code_Near_Call]
; ============================================================================

sub_FFF51462:
  ; XREF IN: 0xFFF3420D(Code_Near_Call), 0xFFF3422D(Code_Near_Call), 0xFFF3B978(Code_Near_Call), 0xFFF5110C(Code_Near_Call)
  FFF51462  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51468  5941EC            movu.b  0ECh[r4], r1
  FFF5146B  02                rts
