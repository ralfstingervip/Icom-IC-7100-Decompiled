; ============================================================================
; Function: sub_FFF0F17D
; Address:  0xFFF0F17D - 0xFFF0F189 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EA08 (sub_FFF0E9E5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0EF25 (sub_FFF0EF25) [Code_Near_Jump]
; ============================================================================

sub_FFF0F17D:
  ; XREF IN: 0xFFF0EA08(Code_Near_Call)
  FFF0F17D  FB42E68C0000      mov.l   #byte_8CE6, r4  ; XREF OUT: 0x00008CE6:byte_8CE6
  FFF0F183  3CC000            mov.b   #0, 10h[r4]
  FFF0F186  389FFD            bra.w   sub_FFF0EF25  ; XREF OUT: 0xFFF0EF25:sub_FFF0EF25
