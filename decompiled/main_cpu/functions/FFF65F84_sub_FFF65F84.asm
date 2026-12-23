; ============================================================================
; Function: sub_FFF65F84
; Address:  0xFFF65F84 - 0xFFF65F8D (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF638EC (sub_FFF6386A) [Code_Near_Call]
;   <- 0xFFF6920E (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF697EE (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF6A8D5 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF65F84:
  ; XREF IN: 0xFFF638EC(Code_Near_Call), 0xFFF6920E(Code_Near_Call), 0xFFF697EE(Code_Near_Call), 0xFFF6A8D5(Code_Near_Call)
  FFF65F84  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF65F8A  5841              movu.b  [r4], r1
  FFF65F8C  02                rts
