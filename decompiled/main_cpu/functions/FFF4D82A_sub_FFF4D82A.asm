; ============================================================================
; Function: sub_FFF4D82A
; Address:  0xFFF4D82A - 0xFFF4D831 (size=7 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF1F50C (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F59A (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF34747 (sub_FFF3470C) [Code_Near_Call]
;   <- 0xFFF3F07B (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF4CC7F (sub_FFF4CC77) [Code_Near_Call]
;   <- 0xFFF4CCA0 (sub_FFF4CC86) [Code_Near_Call]
;   <- 0xFFF4CCBC (sub_FFF4CCA9) [Code_Near_Call]
;   <- 0xFFF4CD74 (sub_FFF4CD1B) [Code_Near_Call]
;   <- 0xFFF4CE26 (sub_FFF4CDCD) [Code_Near_Call]
;   <- 0xFFF4CF15 (sub_FFF4CEA3) [Code_Near_Call]
;   <- 0xFFF4CFEF (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D02D (sub_FFF4CFF7) [Code_Near_Call]
;   <- 0xFFF4D058 (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D08E (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0C2 (sub_FFF4D0A0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Jump]
; ============================================================================

sub_FFF4D82A:
  ; XREF IN: 0xFFF1F50C(Code_Near_Call), 0xFFF1F59A(Code_Near_Call), 0xFFF34747(Code_Near_Call), 0xFFF3F07B(Code_Near_Call), 0xFFF4CC7F(Code_Near_Call), 0xFFF4CCA0(Code_Near_Call), 0xFFF4CCBC(Code_Near_Call), 0xFFF4CD74(Code_Near_Call), ... (+7)
  FFF4D82A  6602              mov.l   #0, r2
  FFF4D82C  6611              mov.l   #1, r1
  FFF4D82E  389B02            bra.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
