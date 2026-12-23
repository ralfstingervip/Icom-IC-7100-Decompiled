; ============================================================================
; Function: sub_FFF4FB5A
; Address:  0xFFF4FB5A - 0xFFF4FB6E (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FE41 (sub_FFF4FE07) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF58559 (sub_FFF58559) [Code_Near_Jump]
; ============================================================================

sub_FFF4FB5A:
  ; XREF IN: 0xFFF4FE41(Code_Near_Jump)
  FFF4FB5A  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FB60  F057              bset    #7, [r5].b
  FFF4FB62  FB229DE80000      mov.l   #byte_E89D, r2  ; XREF OUT: 0x0000E89D:byte_E89D
  FFF4FB68  6611              mov.l   #1, r1
  FFF4FB6A  04EF8900          bra.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
