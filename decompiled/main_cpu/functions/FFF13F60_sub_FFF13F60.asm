; ============================================================================
; Function: sub_FFF13F60
; Address:  0xFFF13F60 - 0xFFF13F83 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD3F (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF13F60:
  ; XREF IN: 0xFFF1BD3F(Code_Near_Call)
  FFF13F60  FB42988D0000      mov.l   #byte_8D98, r4  ; XREF OUT: 0x00008D98:byte_8D98
  FFF13F66  F84400            mov.b   #0, [r4]
  FFF13F69  FB42978D0000      mov.l   #byte_8D97, r4  ; XREF OUT: 0x00008D97:byte_8D97
  FFF13F6F  F84430            mov.b   #30h, [r4] ; '0'
  FFF13F72  FB22F8D50000      mov.l   #byte_D5F8, r2  ; XREF OUT: 0x0000D5F8:byte_D5F8
  FFF13F78  FB12B18D0000      mov.l   #byte_8DB1, r1  ; XREF OUT: 0x00008DB1:byte_8DB1
  FFF13F7E  6673              mov.l   #7, r3
  FFF13F80  7F8F              smovf
  FFF13F82  02                rts
