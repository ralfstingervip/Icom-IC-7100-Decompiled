; ============================================================================
; Function: sub_FFF28053
; Address:  0xFFF28053 - 0xFFF28066 (size=19 bytes, chunks=1)
; Callers (85):
;   <- 0xFFF05E66 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05EBC (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF08A6E (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF0B1D0 (sub_FFF0B146) [Code_Near_Call]
;   <- 0xFFF14D03 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF2625E (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2626A (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF263D5 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF26487 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF271E5 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF27CAA (sub_FFF27B3C) [Code_Near_Call]
;   <- 0xFFF28170 (sub_FFF28126) [Code_Near_Call]
;   <- 0xFFF2C5D1 (sub_FFF2C54B) [Code_Near_Call]
;   <- 0xFFF2D42B (sub_FFF2D3E7) [Code_Near_Call]
;   <- 0xFFF2D499 (sub_FFF2D46A) [Code_Near_Call]
;   <- 0xFFF2DC4D (sub_FFF2DC36) [Code_Near_Call]
;   <- 0xFFF2DCB5 (sub_FFF2DC9D) [Code_Near_Call]
;   <- 0xFFF2DD14 (sub_FFF2DCFC) [Code_Near_Call]
;   <- 0xFFF2E7D7 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2E7E4 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2E7F2 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EA07 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EC11 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2ED54 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2ED7A (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F1DC (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2FA19 (sub_FFF2F9C5) [Code_Near_Call]
;   <- 0xFFF2FA2C (sub_FFF2F9C5) [Code_Near_Call]
;   <- 0xFFF2FA90 (sub_FFF2FA3C) [Code_Near_Call]
;   <- 0xFFF2FAA3 (sub_FFF2FA3C) [Code_Near_Call]
;   <- 0xFFF2FBAD (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FC9B (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FD46 (sub_FFF2FCD7) [Code_Near_Call]
;   <- 0xFFF2FE5B (sub_FFF2FD51) [Code_Near_Call]
;   <- 0xFFF2FF42 (sub_FFF2FE66) [Code_Near_Call]
;   <- 0xFFF30056 (sub_FFF2FFAD) [Code_Near_Call]
;   <- 0xFFF302E6 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF302FC (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30313 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF3050D (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30522 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30538 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF3054E (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30563 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF307C7 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF308BF (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF308CC (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF30BB3 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30BC1 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30FED (sub_FFF30F8C) [Code_Near_Jump]
;   ... (35 more callers)
; ============================================================================

sub_FFF28053:
  ; XREF IN: 0xFFF05E66(Code_Near_Call), 0xFFF05EBC(Code_Near_Call), 0xFFF08A6E(Code_Near_Call), 0xFFF0B1D0(Code_Near_Call), 0xFFF14D03(Code_Near_Call), 0xFFF2625E(Code_Near_Call), 0xFFF2626A(Code_Near_Call), 0xFFF263D5(Code_Near_Call), ... (+77)
  FFF28053  5B33              movu.b  r3, r3
  FFF28055  0A                bra.s   loc_FFF2805F  ; XREF OUT: 0xFFF2805F:loc_FFF2805F
loc_FFF28056:
  ; XREF IN: 0xFFF28063(Code_Near_Jump)
  FFF28056  4413              cmp     [r1], r3
  FFF28058  1B                bne.s   loc_FFF2805B  ; XREF OUT: 0xFFF2805B:loc_FFF2805B
  FFF28059  C314              mov.b   r4, [r1]
loc_FFF2805B:
  ; XREF IN: 0xFFF28058(Code_Near_Jump)
  FFF2805B  6211              add     #1, r1
  FFF2805D  6012              sub     #1, r2
loc_FFF2805F:
  ; XREF IN: 0xFFF28055(Code_Near_Jump)
  FFF2805F  5B22              movu.b  r2, r2
  FFF28061  6102              cmp     #0, r2
  FFF28063  2AF3              bgt.b   loc_FFF28056  ; XREF OUT: 0xFFF28056:loc_FFF28056
  FFF28065  02                rts
