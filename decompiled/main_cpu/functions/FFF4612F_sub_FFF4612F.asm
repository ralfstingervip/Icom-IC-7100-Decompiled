; ============================================================================
; Function: sub_FFF4612F
; Address:  0xFFF4612F - 0xFFF46148 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF460C5 (sub_FFF460BA) [Code_Near_Call]
; ============================================================================

sub_FFF4612F:
  ; XREF IN: 0xFFF460C5(Code_Near_Call)
  FFF4612F  FB52B8DC0000      mov.l   #byte_DCB8, r5  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF46135  F05E              bclr    #6, [r5].b
  FFF46137  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF4613D  F05E              bclr    #6, [r5].b
  FFF4613F  FB52BADC0000      mov.l   #byte_DCBA, r5  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF46145  F05F              bclr    #7, [r5].b
  FFF46147  02                rts
