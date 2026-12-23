; ============================================================================
; Function: sub_FFF2D4DC
; Address:  0xFFF2D4DC - 0xFFF2D4F9 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E4B3 (sub_FFF2E41D) [Code_Near_Call]
; ============================================================================

sub_FFF2D4DC:
  ; XREF IN: 0xFFF2E4B3(Code_Near_Call)
  FFF2D4DC  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2D4E2  59553E            movu.b  3Eh[r5], r5
  FFF2D4E5  FB1237BF0000      mov.l   #byte_BF37, r1  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF2D4EB  751518            mul     #18h, r5
  FFF2D4EE  4B51              add     r5, r1
  FFF2D4F0  754318            mov.l   #18h, r3
  FFF2D4F3  7542FF            mov.l   #-1, r2
  FFF2D4F6  7F88              sstr.b
  FFF2D4F8  02                rts
