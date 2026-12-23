; ============================================================================
; Function: sub_FFF42998
; Address:  0xFFF42998 - 0xFFF429AC (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD5F (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF42998:
  ; XREF IN: 0xFFF1BD5F(Code_Near_Call)
  FFF42998  7545FF            mov.l   #-1, r5
  FFF4299B  FB42000B0000      mov.l   #byte_B00, r4  ; XREF OUT: 0x00000B00:byte_B00
  FFF429A1  C345              mov.b   r5, [r4]
  FFF429A3  FB42080B0000      mov.l   #byte_B08, r4  ; XREF OUT: 0x00000B08:byte_B08
  FFF429A9  C345              mov.b   r5, [r4]
  FFF429AB  02                rts
