; ============================================================================
; Function: sub_FFF4EE84
; Address:  0xFFF4EE84 - 0xFFF4EE8D (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF43BAE (sub_FFF43BAE) [Code_Near_Call]
;   <- 0xFFF44228 (sub_FFF44226) [Code_Near_Call]
;   <- 0xFFF4EB1E (sub_FFF4EAF2) [Code_Near_Call]
; ============================================================================

sub_FFF4EE84:
  ; XREF IN: 0xFFF43BAE(Code_Near_Call), 0xFFF44228(Code_Near_Call), 0xFFF4EB1E(Code_Near_Call)
  FFF4EE84  FB42E7E60000      mov.l   #byte_E6E7, r4  ; XREF OUT: 0x0000E6E7:byte_E6E7
  FFF4EE8A  5841              movu.b  [r4], r1
  FFF4EE8C  02                rts
