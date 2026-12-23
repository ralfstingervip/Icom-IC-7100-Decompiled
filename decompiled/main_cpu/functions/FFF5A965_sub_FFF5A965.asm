; ============================================================================
; Function: sub_FFF5A965
; Address:  0xFFF5A965 - 0xFFF5A96E (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D4AC (sub_FFF4D4AC) [Code_Near_Jump]
;   <- 0xFFF4FD95 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF5A99D (sub_FFF5A997) [Code_Near_Call]
; ============================================================================

sub_FFF5A965:
  ; XREF IN: 0xFFF4D4AC(Code_Near_Jump), 0xFFF4FD95(Code_Near_Call), 0xFFF5A99D(Code_Near_Call)
  FFF5A965  FB42F6FB0000      mov.l   #byte_FBF6, r4  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5A96B  5841              movu.b  [r4], r1
  FFF5A96D  02                rts
