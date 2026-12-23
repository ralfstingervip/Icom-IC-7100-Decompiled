; ============================================================================
; Function: sub_FFF550BC
; Address:  0xFFF550BC - 0xFFF55150 (size=148 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF386B5 (sub_FFF386B3) [Code_Near_Call]
;   <- 0xFFF386CE (sub_FFF386C8) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF55D2C (sub_FFF55D2C) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF55D71 (sub_FFF55D71) [Code_Near_Call]
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
; ============================================================================

sub_FFF550BC:
  ; XREF IN: 0xFFF386B5(Code_Near_Call), 0xFFF386CE(Code_Near_Call)
  FFF550BC  6E67              pushm   r6-r7
  FFF550BE  6080              sub     #8, sp
  FFF550C0  5B16              movu.b  r1, r6
  FFF550C2  396A0C            bsr.w   sub_FFF55D2C  ; XREF OUT: 0xFFF55D2C:sub_FFF55D2C
  FFF550C5  6617              mov.l   #1, r7
  FFF550C7  6101              cmp     #0, r1
  FFF550C9  2112              bne.b   loc_FFF550DB  ; XREF OUT: 0xFFF550DB:loc_FFF550DB
  FFF550CB  6106              cmp     #0, r6
  FFF550CD  207E              beq.b   loc_FFF5514B  ; XREF OUT: 0xFFF5514B:loc_FFF5514B
  FFF550CF  6603              mov.l   #0, r3
  FFF550D1  6612              mov.l   #1, r2
  FFF550D3  6631              mov.l   #3, r1
  FFF550D5  05D9BEFB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF550D9  2E72              bra.b   loc_FFF5514B  ; XREF OUT: 0xFFF5514B:loc_FFF5514B
loc_FFF550DB:
  ; XREF IN: 0xFFF550C9(Code_Near_Jump)
  FFF550DB  6106              cmp     #0, r6
  FFF550DD  206C              beq.b   loc_FFF55149  ; XREF OUT: 0xFFF55149:loc_FFF55149
  FFF550DF  FB12EBF10000      mov.l   #byte_F1EB, r1  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF550E5  398C0C            bsr.w   sub_FFF55D71  ; XREF OUT: 0xFFF55D71:sub_FFF55D71
  FFF550E8  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF550EE  B04D              movu.b  1[r4], r5
  FFF550F0  FB42EBF10000      mov.l   #byte_F1EB, r4  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF550F6  87C5              mov.b   r5, 1Eh[r4]
  FFF550F8  6105              cmp     #0, r5
  FFF550FA  200E              beq.b   loc_FFF55108  ; XREF OUT: 0xFFF55108:loc_FFF55108
  FFF550FC  FB120AF20000      mov.l   #byte_F20A, r1  ; XREF OUT: 0x0000F20A:byte_F20A
  FFF55102  EF52              mov.l   r5, r2
  FFF55104  05BB6A00          bsr.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
loc_FFF55108:
  ; XREF IN: 0xFFF550FA(Code_Near_Jump)
  FFF55108  EF01              mov.l   sp, r1
  FFF5510A  05D044FE          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF5510E  FB52F3F10000      mov.l   #byte_F1F3, r5  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF55114  C10502            mov.b   8+var_6[sp], [r5]
  FFF55117  C5050101          mov.b   8+var_7[sp], 1[r5]
  FFF5511B  C40502            mov.b   8+var_8[sp], 2[r5]
  FFF5511E  FB52F6F10000      mov.l   #byte_F1F6, r5  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF55124  C10504            mov.b   8+var_4[sp], [r5]
  FFF55127  C5050501          mov.b   8+var_3[sp], 1[r5]
  FFF5512B  C5050602          mov.b   8+var_2[sp], 2[r5]
  FFF5512F  FB1282F20000      mov.l   #byte_F282, r1  ; XREF OUT: 0x0000F282:byte_F282
  FFF55135  FB22EBF10000      mov.l   #byte_F1EB, r2  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF5513B  75431F            mov.l   #1Fh, r3
  FFF5513E  7F8F              smovf
  FFF55140  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55146  F15766            bset    #7, 66h[r5].b
loc_FFF55149:
  ; XREF IN: 0xFFF550DD(Code_Near_Jump)
  FFF55149  6607              mov.l   #0, r7
loc_FFF5514B:
  ; XREF IN: 0xFFF550CD(Code_Near_Jump), 0xFFF550D9(Code_Near_Jump)
  FFF5514B  EF71              mov.l   r7, r1
  FFF5514D  3F6704            rtsd    #10h, r6-r7
