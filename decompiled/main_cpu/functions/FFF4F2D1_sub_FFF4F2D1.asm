; ============================================================================
; Function: sub_FFF4F2D1
; Address:  0xFFF4F2D1 - 0xFFF4F2E6 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E9EE (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4F2D1:
  ; XREF IN: 0xFFF4E9EE(Code_Near_Call)
  FFF4F2D1  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4F2D7  F455              btst    #5, [r5].b
  FFF4F2D9  210C              bne.b   loc_FFF4F2E5  ; XREF OUT: 0xFFF4F2E5:loc_FFF4F2E5
  FFF4F2DB  F055              bset    #5, [r5].b
  FFF4F2DD  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4F2E3  F056              bset    #6, [r5].b
loc_FFF4F2E5:
  ; XREF IN: 0xFFF4F2D9(Code_Near_Jump)
  FFF4F2E5  02                rts
