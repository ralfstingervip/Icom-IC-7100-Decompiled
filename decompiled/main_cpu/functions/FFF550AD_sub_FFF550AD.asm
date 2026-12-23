; ============================================================================
; Function: sub_FFF550AD
; Address:  0xFFF550AD - 0xFFF550BC (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BC74 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF55CC7 (sub_FFF55CC7) [Code_Near_Call]
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Jump]
; ============================================================================

sub_FFF550AD:
  ; XREF IN: 0xFFF2BC74(Code_Near_Call)
  FFF550AD  EF12              mov.l   r1, r2
  FFF550AF  FB127CF20000      mov.l   #byte_F27C, r1  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF550B5  5B22              movu.b  r2, r2
  FFF550B7  39100C            bsr.w   sub_FFF55CC7  ; XREF OUT: 0xFFF55CC7:sub_FFF55CC7
  FFF550BA  2EAF              bra.b   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
