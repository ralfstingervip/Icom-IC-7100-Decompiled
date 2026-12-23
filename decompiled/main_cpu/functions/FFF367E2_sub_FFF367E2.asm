; ============================================================================
; Function: sub_FFF367E2
; Address:  0xFFF367E2 - 0xFFF367FC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EFB1 (sub_FFF3EF7E) [Code_Near_Call]
; ============================================================================

sub_FFF367E2:
  ; XREF IN: 0xFFF3EFB1(Code_Near_Call)
  FFF367E2  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF367E8  594534            movu.b  34h[r4], r5
  FFF367EB  75253F            and     #3Fh, r5 ; '?'
  FFF367EE  C74534            mov.b   r5, 34h[r4]
  FFF367F1  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF367F7  F05F              bclr    #7, [r5].b
  FFF367F9  F05E              bclr    #6, [r5].b
  FFF367FB  02                rts
