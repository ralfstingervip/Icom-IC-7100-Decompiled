; ============================================================================
; Function: sub_FFF3C392
; Address:  0xFFF3C392 - 0xFFF3C3AD (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F089 (sub_FFF3EFFB) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
; ============================================================================

sub_FFF3C392:
  ; XREF IN: 0xFFF3F089(Code_Near_Call)
  FFF3C392  3944FF            bsr.w   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF3C395  FB42D9C00000      mov.l   #byte_C0D9, r4  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF3C39B  D1440E            mov.w   1Ch[r4], [r4]
  FFF3C39E  BBC9              movu.w  1Eh[r4], r1
  FFF3C3A0  9049              mov.w   r1, 2[r4]
  FFF3C3A2  394BFD            bsr.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF3C3A5  05888BFE          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
  FFF3C3A9  049256FD          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
