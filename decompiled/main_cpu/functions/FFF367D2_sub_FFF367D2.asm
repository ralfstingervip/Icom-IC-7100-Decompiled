; ============================================================================
; Function: sub_FFF367D2
; Address:  0xFFF367D2 - 0xFFF367E2 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C8BA (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF367D2:
  ; XREF IN: 0xFFF1C8BA(Code_Near_Call)
  FFF367D2  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF367D8  594534            movu.b  34h[r4], r5
  FFF367DB  75253F            and     #3Fh, r5 ; '?'
  FFF367DE  C74534            mov.b   r5, 34h[r4]
  FFF367E1  02                rts
