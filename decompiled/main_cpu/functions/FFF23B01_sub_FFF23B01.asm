; ============================================================================
; Function: sub_FFF23B01
; Address:  0xFFF23B01 - 0xFFF23B05 (size=81 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF23B07 (sub_FFF23B05) [Code_Near_Jump]
;   <- 0xFFF23B0B (sub_FFF23B09) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF1111F (sub_FFF1111F) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF23B01..0xFFF23B05 ---
sub_FFF23B01:
  ; XREF IN: 0xFFF7FA4C(Data_Offset)
  FFF23B01  6601              mov.l   #0, r1
  FFF23B03  2EB1              bra.b   loc_FFF23AB4  ; XREF OUT: 0xFFF23AB4:loc_FFF23AB4
; --- Chunk 0xFFF23AB4..0xFFF23B01 ---
loc_FFF23AB4:
  ; XREF IN: 0xFFF23B03(Code_Near_Jump), 0xFFF23B07(Code_Near_Jump), 0xFFF23B0B(Code_Near_Jump)
  FFF23AB4  7EA6              push.l  r6
  FFF23AB6  6040              sub     #4, sp
  FFF23AB8  EF02              mov.l   sp, r2
  FFF23ABA  5B11              movu.b  r1, r1
  FFF23ABC  0563D6FE          bsr.a   sub_FFF1111F  ; XREF OUT: 0xFFF1111F:sub_FFF1111F
  FFF23AC0  5805              movu.b  8+var_8[sp], r5
  FFF23AC2  EF16              mov.l   r1, r6
  FFF23AC4  6125              cmp     #2, r5
  FFF23AC6  19                bne.s   loc_FFF23ACF  ; XREF OUT: 0xFFF23ACF:loc_FFF23ACF
  FFF23AC7  FB227C11F1FF      mov.l   #sub_FFF1117C, r2  ; XREF OUT: 0xFFF1117C:sub_FFF1117C
  FFF23ACD  2E17              bra.b   loc_FFF23AE4  ; XREF OUT: 0xFFF23AE4:loc_FFF23AE4
loc_FFF23ACF:
  ; XREF IN: 0xFFF23AC6(Code_Near_Jump)
  FFF23ACF  6145              cmp     #4, r5
  FFF23AD1  19                bne.s   loc_FFF23ADA  ; XREF OUT: 0xFFF23ADA:loc_FFF23ADA
  FFF23AD2  FB228A11F1FF      mov.l   #sub_FFF1118A, r2  ; XREF OUT: 0xFFF1118A:sub_FFF1118A
  FFF23AD8  2E0C              bra.b   loc_FFF23AE4  ; XREF OUT: 0xFFF23AE4:loc_FFF23AE4
loc_FFF23ADA:
  ; XREF IN: 0xFFF23AD1(Code_Near_Jump)
  FFF23ADA  6155              cmp     #5, r5
  FFF23ADC  210C              bne.b   loc_FFF23AE8  ; XREF OUT: 0xFFF23AE8:loc_FFF23AE8
  FFF23ADE  FB22CA11F1FF      mov.l   #sub_FFF111CA, r2  ; XREF OUT: 0xFFF111CA:sub_FFF111CA
loc_FFF23AE4:
  ; XREF IN: 0xFFF23ACD(Code_Near_Jump), 0xFFF23AD8(Code_Near_Jump)
  FFF23AE4  6624              mov.l   #2, r4
  FFF23AE6  2E0E              bra.b   loc_FFF23AF4  ; XREF OUT: 0xFFF23AF4:loc_FFF23AF4
loc_FFF23AE8:
  ; XREF IN: 0xFFF23ADC(Code_Near_Jump)
  FFF23AE8  6135              cmp     #3, r5
  FFF23AEA  2012              beq.b   loc_FFF23AFC  ; XREF OUT: 0xFFF23AFC:loc_FFF23AFC
  FFF23AEC  FB220BEDF1FF      mov.l   #sub_FFF1ED0B, r2  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23AF2  6614              mov.l   #1, r4
loc_FFF23AF4:
  ; XREF IN: 0xFFF23AE6(Code_Near_Jump)
  FFF23AF4  754325            mov.l   #25h, r3 ; '%'
  FFF23AF7  EF21              mov.l   r2, r1
  FFF23AF9  3957B1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF23AFC:
  ; XREF IN: 0xFFF23AEA(Code_Near_Jump)
  FFF23AFC  EF61              mov.l   r6, r1
  FFF23AFE  3F6602            rtsd    #8, r6-r6
