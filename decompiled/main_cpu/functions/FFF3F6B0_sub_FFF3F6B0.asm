; ============================================================================
; Function: sub_FFF3F6B0
; Address:  0xFFF3F6B0 - 0xFFF3F6F6 (size=70 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF04FFB (sub_FFF04EFA) [Code_Near_Call]
;   <- 0xFFF0523E (sub_FFF05171) [Code_Near_Call]
;   <- 0xFFF052AA (sub_FFF05171) [Code_Near_Call]
;   <- 0xFFF0B6F2 (sub_FFF0B6D1) [Code_Near_Call]
;   <- 0xFFF0E65B (sub_FFF0E62F) [Code_Near_Call]
;   <- 0xFFF13F99 (sub_FFF13F93) [Code_Near_Call]
;   <- 0xFFF22DB5 (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF23924 (sub_FFF23913) [Code_Near_Call]
;   <- 0xFFF25AAE (sub_FFF25AA8) [Code_Near_Call]
;   <- 0xFFF26AC7 (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF26B33 (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF36D93 (sub_FFF36D8F) [Code_Near_Call]
;   <- 0xFFF3E50B (sub_FFF3E4DD) [Code_Near_Call]
;   <- 0xFFF3E6C2 (sub_FFF3E6A9) [Code_Near_Call]
;   <- 0xFFF3F71E (sub_FFF3F6F6) [Code_Near_Call]
;   <- 0xFFF413E4 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF42A02 (sub_FFF42A00) [Code_Near_Call]
;   <- 0xFFF42A52 (sub_FFF42A39) [Code_Near_Call]
;   <- 0xFFF6CFD0 (sub_FFF6CF6F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3E4D4 (sub_FFF3E4D4) [Code_Near_Call]
; ============================================================================

sub_FFF3F6B0:
  ; XREF IN: 0xFFF04FFB(Code_Near_Call), 0xFFF0523E(Code_Near_Call), 0xFFF052AA(Code_Near_Call), 0xFFF0B6F2(Code_Near_Call), 0xFFF0E65B(Code_Near_Call), 0xFFF13F99(Code_Near_Call), 0xFFF22DB5(Code_Near_Call), 0xFFF23924(Code_Near_Call), ... (+11)
  FFF3F6B0  0515EEFF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3F6B4  6101              cmp     #0, r1
  FFF3F6B6  11                beq.s   loc_FFF3F6BF  ; XREF OUT: 0xFFF3F6BF:loc_FFF3F6BF
  FFF3F6B7  051DEEFF          bsr.a   sub_FFF3E4D4  ; XREF OUT: 0xFFF3E4D4:sub_FFF3E4D4
  FFF3F6BB  EF15              mov.l   r1, r5
  FFF3F6BD  2E36              bra.b   loc_FFF3F6F3  ; XREF OUT: 0xFFF3F6F3:loc_FFF3F6F3
loc_FFF3F6BF:
  ; XREF IN: 0xFFF3F6B6(Code_Near_Jump)
  FFF3F6BF  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F6C5  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F6CB  EC25              mov.l   [r2], r5
  FFF3F6CD  F446              btst    #6, [r4].b
  FFF3F6CF  15                beq.s   loc_FFF3F6D4  ; XREF OUT: 0xFFF3F6D4:loc_FFF3F6D4
  FFF3F6D0  AA2D              mov.l   24h[r2], r5
  FFF3F6D2  2E21              bra.b   loc_FFF3F6F3  ; XREF OUT: 0xFFF3F6F3:loc_FFF3F6F3
loc_FFF3F6D4:
  ; XREF IN: 0xFFF3F6CF(Code_Near_Jump)
  FFF3F6D4  B12B              movu.b  5[r2], r3
  FFF3F6D6  6DD3              shll    #1Dh, r3
  FFF3F6D8  69E3              shlr    #1Eh, r3
  FFF3F6DA  5B34              movu.b  r3, r4
  FFF3F6DC  6104              cmp     #0, r4
  FFF3F6DE  2015              beq.b   loc_FFF3F6F3  ; XREF OUT: 0xFFF3F6F3:loc_FFF3F6F3
  FFF3F6E0  FB32AFD50000      mov.l   #byte_D5AF, r3  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF3F6E6  5834              movu.b  [r3], r4
  FFF3F6E8  6104              cmp     #0, r4
  FFF3F6EA  19                bne.s   loc_FFF3F6F3  ; XREF OUT: 0xFFF3F6F3:loc_FFF3F6F3
  FFF3F6EB  FB5248080000      mov.l   #byte_848, r5  ; XREF OUT: 0x00000848:byte_848
  FFF3F6F1  EC55              mov.l   [r5], r5
loc_FFF3F6F3:
  ; XREF IN: 0xFFF3F6BD(Code_Near_Jump), 0xFFF3F6D2(Code_Near_Jump), 0xFFF3F6DE(Code_Near_Jump), 0xFFF3F6EA(Code_Near_Jump)
  FFF3F6F3  EF51              mov.l   r5, r1
  FFF3F6F5  02                rts
