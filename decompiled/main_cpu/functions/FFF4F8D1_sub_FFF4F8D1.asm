; ============================================================================
; Function: sub_FFF4F8D1
; Address:  0xFFF4F8D1 - 0xFFF4F8EB (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11CCF (sub_FFF11C5D) [Code_Near_Call]
; ============================================================================

sub_FFF4F8D1:
  ; XREF IN: 0xFFF11CCF(Code_Near_Call)
  FFF4F8D1  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F8D7  F057              bset    #7, [r5].b
  FFF4F8D9  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F8DF  F057              bset    #7, [r5].b
  FFF4F8E1  FB52343F0000      mov.l   #byte_3F34, r5  ; XREF OUT: 0x00003F34:byte_3F34
  FFF4F8E7  F85400            mov.b   #0, [r5]
  FFF4F8EA  02                rts
