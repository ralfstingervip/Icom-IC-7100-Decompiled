; ============================================================================
; Function: sub_FFF04789
; Address:  0xFFF04789 - 0xFFF047C3 (size=58 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0372A (sub_FFF03691) [Code_Near_Call]
;   <- 0xFFF28EF6 (sub_FFF28ED0) [Code_Near_Call]
; ============================================================================

sub_FFF04789:
  ; XREF IN: 0xFFF0372A(Code_Near_Call), 0xFFF28EF6(Code_Near_Call)
  FFF04789  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0478F  59F208            movu.b  8[r15], r2
  FFF04792  6102              cmp     #0, r2
  FFF04794  2015              beq.b   loc_FFF047A9  ; XREF OUT: 0xFFF047A9:loc_FFF047A9
  FFF04796  FB52EA360000      mov.l   #byte_36EA, r5  ; XREF OUT: 0x000036EA:byte_36EA
  FFF0479C  B8D4              movu.w  4[r5], r4
  FFF0479E  06C5F405          cmp     0Ah[r15].uw, r4
  FFF047A2  2907              blt.b   loc_FFF047A9  ; XREF OUT: 0xFFF047A9:loc_FFF047A9
  FFF047A4  6602              mov.l   #0, r2
  FFF047A6  C7F208            mov.b   r2, 8[r15]
loc_FFF047A9:
  ; XREF IN: 0xFFF04794(Code_Near_Jump), 0xFFF047A2(Code_Near_Jump)
  FFF047A9  59F306            movu.b  6[r15], r3
  FFF047AC  6103              cmp     #0, r3
  FFF047AE  2014              beq.b   loc_FFF047C2  ; XREF OUT: 0xFFF047C2:loc_FFF047C2
  FFF047B0  6102              cmp     #0, r2
  FFF047B2  2110              bne.b   loc_FFF047C2  ; XREF OUT: 0xFFF047C2:loc_FFF047C2
  FFF047B4  FB42A4CFF7FF      mov.l   #byte_FFF7CFA4, r4; BE32 data -> 0xFFF9DBE8  ; XREF OUT: 0xFFF7CFA4:byte_FFF7CFA4
  FFF047BA  FE6345            mov.l   [r3, r4], r5
  FFF047BD  59F107            movu.b  7[r15], r1
  FFF047C0  7F05              jmp     r5
loc_FFF047C2:
  ; XREF IN: 0xFFF047AE(Code_Near_Jump), 0xFFF047B2(Code_Near_Jump)
  FFF047C2  02                rts
