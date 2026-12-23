; ============================================================================
; Function: sub_FFF4F81C
; Address:  0xFFF4F81C - 0xFFF4F836 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11BA8 (sub_FFF11B43) [Code_Near_Call]
; ============================================================================

sub_FFF4F81C:
  ; XREF IN: 0xFFF11BA8(Code_Near_Call)
  FFF4F81C  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F822  F056              bset    #6, [r5].b
  FFF4F824  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F82A  F056              bset    #6, [r5].b
  FFF4F82C  FB52383F0000      mov.l   #byte_3F38, r5  ; XREF OUT: 0x00003F38:byte_3F38
  FFF4F832  F85400            mov.b   #0, [r5]
  FFF4F835  02                rts
