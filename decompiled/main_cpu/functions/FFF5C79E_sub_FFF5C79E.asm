; ============================================================================
; Function: sub_FFF5C79E
; Address:  0xFFF5C79E - 0xFFF5C7B3 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D157 (sub_FFF4D153) [Code_Near_Call]
;   <- 0xFFF5CB02 (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5C79E:
  ; XREF IN: 0xFFF4D157(Code_Near_Call), 0xFFF5CB02(Code_Near_Call)
  FFF5C79E  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
  FFF5C7A4  F9448C01          mov.b   #1, 8Ch[r4]
  FFF5C7A8  FB4225150100      mov.l   #byte_11525, r4  ; XREF OUT: 0x00011525:byte_11525
  FFF5C7AE  F8490101          mov.w   #101h, [r4]
  FFF5C7B2  02                rts
