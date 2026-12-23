; ============================================================================
; Function: sub_FFF4F8B7
; Address:  0xFFF4F8B7 - 0xFFF4F8D1 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11C1C (sub_FFF11BCD) [Code_Near_Jump]
; ============================================================================

sub_FFF4F8B7:
  ; XREF IN: 0xFFF11C1C(Code_Near_Jump)
  FFF4F8B7  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F8BD  F052              bset    #2, [r5].b
  FFF4F8BF  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F8C5  F054              bset    #4, [r5].b
  FFF4F8C7  FB52483F0000      mov.l   #byte_3F48, r5  ; XREF OUT: 0x00003F48:byte_3F48
  FFF4F8CD  F85400            mov.b   #0, [r5]
  FFF4F8D0  02                rts
