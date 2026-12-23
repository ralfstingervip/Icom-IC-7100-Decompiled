; ============================================================================
; Function: sub_FFF6FE16
; Address:  0xFFF6FE16 - 0xFFF6FE2A (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF635B5 (sub_FFF6357E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6FE3F (sub_FFF6FE3F) [Code_Near_Jump]
; ============================================================================

sub_FFF6FE16:
  ; XREF IN: 0xFFF635B5(Code_Near_Call)
  FFF6FE16  6615              mov.l   #1, r5
  FFF6FE18  FB42702B0000      mov.l   #byte_2B70, r4  ; XREF OUT: 0x00002B70:byte_2B70
  FFF6FE1E  E345              mov.l   r5, [r4]
  FFF6FE20  FB426C2B0000      mov.l   #byte_2B6C, r4  ; XREF OUT: 0x00002B6C:byte_2B6C
  FFF6FE26  E345              mov.l   r5, [r4]
  FFF6FE28  2E17              bra.b   sub_FFF6FE3F  ; XREF OUT: 0xFFF6FE3F:sub_FFF6FE3F
