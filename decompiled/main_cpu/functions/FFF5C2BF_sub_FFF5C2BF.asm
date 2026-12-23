; ============================================================================
; Function: sub_FFF5C2BF
; Address:  0xFFF5C2BF - 0xFFF5C2E7 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5B80D (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5B82D (sub_FFF5B74F) [Code_Near_Call]
; ============================================================================

sub_FFF5C2BF:
  ; XREF IN: 0xFFF5B80D(Code_Near_Call), 0xFFF5B82D(Code_Near_Call)
  FFF5C2BF  EF4F              mov.l   r4, r15
  FFF5C2C1  5B34              movu.b  r3, r4
  FFF5C2C3  B103              movu.b  arg_0[sp], r3
  FFF5C2C5  4414              cmp     [r1], r4
  FFF5C2C7  211F              bne.b   loc_FFF5C2E6  ; XREF OUT: 0xFFF5C2E6:loc_FFF5C2E6
  FFF5C2C9  5825              movu.b  [r2], r5
  FFF5C2CB  5BFF              movu.b  r15, r15
  FFF5C2CD  47F5              cmp     r15, r5
  FFF5C2CF  1C                bne.s   loc_FFF5C2D3  ; XREF OUT: 0xFFF5C2D3:loc_FFF5C2D3
  FFF5C2D0  C323              mov.b   r3, [r2]
  FFF5C2D2  02                rts
loc_FFF5C2D3:
  ; XREF IN: 0xFFF5C2CF(Code_Near_Jump)
  FFF5C2D3  47F5              cmp     r15, r5
  FFF5C2D5  2B09              ble.b   loc_FFF5C2DE  ; XREF OUT: 0xFFF5C2DE:loc_FFF5C2DE
  FFF5C2D7  4753              cmp     r5, r3
  FFF5C2D9  290D              blt.b   loc_FFF5C2E6  ; XREF OUT: 0xFFF5C2E6:loc_FFF5C2E6
  FFF5C2DB  6015              sub     #1, r5
  FFF5C2DD  0F                bra.s   loc_FFF5C2E4  ; XREF OUT: 0xFFF5C2E4:loc_FFF5C2E4
loc_FFF5C2DE:
  ; XREF IN: 0xFFF5C2D5(Code_Near_Jump)
  FFF5C2DE  4753              cmp     r5, r3
  FFF5C2E0  2A06              bgt.b   loc_FFF5C2E6  ; XREF OUT: 0xFFF5C2E6:loc_FFF5C2E6
  FFF5C2E2  6215              add     #1, r5
loc_FFF5C2E4:
  ; XREF IN: 0xFFF5C2DD(Code_Near_Jump)
  FFF5C2E4  C325              mov.b   r5, [r2]
loc_FFF5C2E6:
  ; XREF IN: 0xFFF5C2C7(Code_Near_Jump), 0xFFF5C2D9(Code_Near_Jump), 0xFFF5C2E0(Code_Near_Jump)
  FFF5C2E6  02                rts
