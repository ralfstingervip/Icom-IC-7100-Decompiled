; ============================================================================
; Function: sub_FFF22CF3
; Address:  0xFFF22CF3 - 0xFFF22CFC (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22CF3:
  ; XREF IN: 0xFFF22CD3(Data_Offset)
  FFF22CF3  66D1              mov.l   #0Dh, r1
  FFF22CF5  05F89301          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22CF9  6601              mov.l   #0, r1
  FFF22CFB  02                rts
