; ============================================================================
; Function: sub_FFF46148
; Address:  0xFFF46148 - 0xFFF46159 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF460C8 (sub_FFF460BA) [Code_Near_Call]
;   <- 0xFFF468B0 (sub_FFF466A9) [Code_Near_Jump]
; ============================================================================

sub_FFF46148:
  ; XREF IN: 0xFFF460C8(Code_Near_Call), 0xFFF468B0(Code_Near_Jump)
  FFF46148  FB52B8DC0000      mov.l   #byte_DCB8, r5  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF4614E  F05F              bclr    #7, [r5].b
  FFF46150  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF46156  F05F              bclr    #7, [r5].b
  FFF46158  02                rts
