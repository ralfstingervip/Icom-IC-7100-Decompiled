; ============================================================================
; Function: sub_FFF0C17D
; Address:  0xFFF0C17D - 0xFFF0C186 (size=9 bytes, chunks=1)
; Callers (20):
;   <- 0xFFF06B58 (sub_FFF06B54) [Code_Near_Call]
;   <- 0xFFF18B9B (sub_FFF18B18) [Code_Near_Call]
;   <- 0xFFF1C138 (sub_FFF1C0A5) [Code_Near_Call]
;   <- 0xFFF1C143 (sub_FFF1C0A5) [Code_Near_Call]
;   <- 0xFFF1C3A4 (sub_FFF1C383) [Code_Near_Call]
;   <- 0xFFF1C3EE (sub_FFF1C3DE) [Code_Near_Call]
;   <- 0xFFF1C503 (sub_FFF1C4F3) [Code_Near_Call]
;   <- 0xFFF1C5F5 (sub_FFF1C5D5) [Code_Near_Call]
;   <- 0xFFF1C646 (sub_FFF1C626) [Code_Near_Call]
;   <- 0xFFF1C6DD (sub_FFF1C6B9) [Code_Near_Call]
;   <- 0xFFF1C75C (sub_FFF1C75C) [Code_Near_Call]
;   <- 0xFFF1E439 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF24C96 (sub_FFF24B9F) [Code_Near_Call]
;   <- 0xFFF24FF2 (sub_FFF24FE3) [Code_Near_Call]
;   <- 0xFFF28E92 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28FBE (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF4EBD1 (sub_FFF4EBC0) [Code_Near_Call]
;   <- 0xFFF65926 (sub_FFF65922) [Code_Near_Call]
;   <- 0xFFF6A22E (sub_FFF6A226) [Code_Near_Call]
;   <- 0xFFF6A90D (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF0C17D:
  ; XREF IN: 0xFFF06B58(Code_Near_Call), 0xFFF18B9B(Code_Near_Call), 0xFFF1C138(Code_Near_Call), 0xFFF1C143(Code_Near_Call), 0xFFF1C3A4(Code_Near_Call), 0xFFF1C3EE(Code_Near_Call), 0xFFF1C503(Code_Near_Call), 0xFFF1C5F5(Code_Near_Call), ... (+12)
  FFF0C17D  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0C183  5841              movu.b  [r4], r1
  FFF0C185  02                rts
