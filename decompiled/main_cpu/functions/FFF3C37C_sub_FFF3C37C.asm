; ============================================================================
; Function: sub_FFF3C37C
; Address:  0xFFF3C37C - 0xFFF3C392 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F058 (sub_FFF3EFFB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF3C37C:
  ; XREF IN: 0xFFF3F058(Code_Near_Call)
  FFF3C37C  395AFF            bsr.w   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF3C37F  FB42D9C00000      mov.l   #byte_C0D9, r4  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF3C385  D4440E            mov.w   [r4], 1Ch[r4]
  FFF3C388  D544010F          mov.w   2[r4], 1Eh[r4]
  FFF3C38C  754122            mov.l   #22h, r1 ; '"'
  FFF3C38F  385EFD            bra.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
