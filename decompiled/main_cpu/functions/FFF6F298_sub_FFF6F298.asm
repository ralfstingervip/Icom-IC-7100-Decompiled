; ============================================================================
; Function: sub_FFF6F298
; Address:  0xFFF6F298 - 0xFFF6F2A7 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6EDF7 (sub_FFF6ED05) [Code_Near_Call]
; ============================================================================

sub_FFF6F298:
  ; XREF IN: 0xFFF6EDF7(Code_Near_Call)
  FFF6F298  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6F29E  B2CD              movu.b  0Bh[r4], r5
  FFF6F2A0  755564            cmp     #64h, r5 ; 'd'
  FFF6F2A3  FCDB12            scgeu.l r1
  FFF6F2A6  02                rts
