; ============================================================================
; Function: sub_FFF03998
; Address:  0xFFF03998 - 0xFFF039A5 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0358C (sub_FFF0354E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF039D9 (sub_FFF039D9) [Code_Near_Jump]
; ============================================================================

sub_FFF03998:
  ; XREF IN: 0xFFF0358C(Code_Near_Call)
  FFF03998  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0399E  C341              mov.b   r1, [r4]
  FFF039A0  3D4100            mov.w   #0, 2[r4]
  FFF039A3  2E36              bra.b   sub_FFF039D9  ; XREF OUT: 0xFFF039D9:sub_FFF039D9
