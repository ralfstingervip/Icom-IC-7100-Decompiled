; ============================================================================
; Function: sub_FFF5D62F
; Address:  0xFFF5D62F - 0xFFF5D642 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A936 (sub_FFF6A929) [Code_Near_Call]
; ============================================================================

sub_FFF5D62F:
  ; XREF IN: 0xFFF6A936(Code_Near_Call)
  FFF5D62F  6605              mov.l   #0, r5
  FFF5D631  FB4250140000      mov.l   #byte_1450, r4  ; XREF OUT: 0x00001450:byte_1450
  FFF5D637  E345              mov.l   r5, [r4]
  FFF5D639  FB42DC2B0000      mov.l   #byte_2BDC, r4  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF5D63F  E345              mov.l   r5, [r4]
  FFF5D641  02                rts
