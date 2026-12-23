; ============================================================================
; Function: sub_FFF7A1B8
; Address:  0xFFF7A1B8 - 0xFFF7A265 (size=173 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF60F55 (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF79D49 (sub_FFF79CFD) [Code_Near_Call]
;   <- 0xFFF7A2D8 (sub_FFF7A265) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A1A1 (sub_FFF7A1A1) [Code_Near_Call]
; ============================================================================

sub_FFF7A1B8:
  ; XREF IN: 0xFFF60F55(Code_Near_Call), 0xFFF79D49(Code_Near_Call), 0xFFF7A2D8(Code_Near_Call)
  FFF7A1B8  6E68              pushm   r6-r8
  FFF7A1BA  7216BE01          add     #1BEh, r1, r6
  FFF7A1BE  596540            movu.b  40h[r6], r5
  FFF7A1C1  EF27              mov.l   r2, r7
  FFF7A1C3  755555            cmp     #55h, r5 ; 'U'
  FFF7A1C6  3B9600            bne.w   loc_FFF7A25C  ; XREF OUT: 0xFFF7A25C:loc_FFF7A25C
  FFF7A1C9  596541            movu.b  41h[r6], r5
  FFF7A1CC  7555AA            cmp     #-56h, r5
  FFF7A1CF  3B8D00            bne.w   loc_FFF7A25C  ; XREF OUT: 0xFFF7A25C:loc_FFF7A25C
  FFF7A1D2  5815              movu.b  [r1], r5
  FFF7A1D4  7555EB            cmp     #-15h, r5
  FFF7A1D7  16                beq.s   loc_FFF7A1DD  ; XREF OUT: 0xFFF7A1DD:loc_FFF7A1DD
  FFF7A1D8  7555E9            cmp     #-17h, r5
  FFF7A1DB  212A              bne.b   loc_FFF7A205  ; XREF OUT: 0xFFF7A205:loc_FFF7A205
loc_FFF7A1DD:
  ; XREF IN: 0xFFF7A1D7(Code_Near_Jump)
  FFF7A1DD  B595              movu.b  16h[r1], r5
  FFF7A1DF  6105              cmp     #0, r5
  FFF7A1E1  2176              bne.b   loc_FFF7A257  ; XREF OUT: 0xFFF7A257:loc_FFF7A257
  FFF7A1E3  B59D              movu.b  17h[r1], r5
  FFF7A1E5  6105              cmp     #0, r5
  FFF7A1E7  2170              bne.b   loc_FFF7A257  ; XREF OUT: 0xFFF7A257:loc_FFF7A257
  FFF7A1E9  591524            movu.b  24h[r1], r5
  FFF7A1EC  6105              cmp     #0, r5
  FFF7A1EE  2169              bne.b   loc_FFF7A257  ; XREF OUT: 0xFFF7A257:loc_FFF7A257
  FFF7A1F0  591525            movu.b  25h[r1], r5
  FFF7A1F3  6105              cmp     #0, r5
  FFF7A1F5  2162              bne.b   loc_FFF7A257  ; XREF OUT: 0xFFF7A257:loc_FFF7A257
  FFF7A1F7  591526            movu.b  26h[r1], r5
  FFF7A1FA  6105              cmp     #0, r5
  FFF7A1FC  215B              bne.b   loc_FFF7A257  ; XREF OUT: 0xFFF7A257:loc_FFF7A257
  FFF7A1FE  591527            movu.b  27h[r1], r5
  FFF7A201  6105              cmp     #0, r5
  FFF7A203  2154              bne.b   loc_FFF7A257  ; XREF OUT: 0xFFF7A257:loc_FFF7A257
loc_FFF7A205:
  ; XREF IN: 0xFFF7A1DB(Code_Near_Jump)
  FFF7A205  6648              mov.l   #4, r8
loc_FFF7A207:
  ; XREF IN: 0xFFF7A253(Code_Near_Jump)
  FFF7A207  C067              mov.b   [r6], [r7]
  FFF7A209  C5670401          mov.b   4[r6], 1[r7]
  FFF7A20D  716201            add     #1, r6, r2
  FFF7A210  717102            add     #2, r7, r1
  FFF7A213  398EFF            bsr.w   sub_FFF7A1A1  ; XREF OUT: 0xFFF7A1A1:sub_FFF7A1A1
  FFF7A216  716205            add     #5, r6, r2
  FFF7A219  717106            add     #6, r7, r1
  FFF7A21C  3985FF            bsr.w   sub_FFF7A1A1  ; XREF OUT: 0xFFF7A1A1:sub_FFF7A1A1
  FFF7A21F  B2EC              movu.b  0Bh[r6], r4
  FFF7A221  B2E5              movu.b  0Ah[r6], r5
  FFF7A223  6D84              shll    #18h, r4
  FFF7A225  6D05              shll    #10h, r5
  FFF7A227  5754              or      r5, r4
  FFF7A229  B26D              movu.b  9[r6], r5
  FFF7A22B  6601              mov.l   #0, r1
  FFF7A22D  6C85              shll    #8, r5
  FFF7A22F  5754              or      r5, r4
  FFF7A231  556408            or      8[r6], r4
  FFF7A234  A0FC              mov.l   r4, 0Ch[r7]
  FFF7A236  B3EC              movu.b  0Fh[r6], r4
  FFF7A238  B3E5              movu.b  0Eh[r6], r5
  FFF7A23A  6D84              shll    #18h, r4
  FFF7A23C  6D05              shll    #10h, r5
  FFF7A23E  5754              or      r5, r4
  FFF7A240  B36D              movu.b  0Dh[r6], r5
  FFF7A242  6C85              shll    #8, r5
  FFF7A244  5754              or      r5, r4
  FFF7A246  55640C            or      0Ch[r6], r4
  FFF7A249  A174              mov.l   r4, 10h[r7]
  FFF7A24B  716610            add     #10h, r6, r6
  FFF7A24E  717714            add     #14h, r7, r7
  FFF7A251  6018              sub     #1, r8
  FFF7A253  21B4              bne.b   loc_FFF7A207  ; XREF OUT: 0xFFF7A207:loc_FFF7A207
  FFF7A255  2E0D              bra.b   loc_FFF7A262  ; XREF OUT: 0xFFF7A262:loc_FFF7A262
loc_FFF7A257:
  ; XREF IN: 0xFFF7A1E1(Code_Near_Jump), 0xFFF7A1E7(Code_Near_Jump), 0xFFF7A1EE(Code_Near_Jump), 0xFFF7A1F5(Code_Near_Jump), 0xFFF7A1FC(Code_Near_Jump), 0xFFF7A203(Code_Near_Jump)
  FFF7A257  6611              mov.l   #1, r1
  FFF7A259  3F6803            rtsd    #0Ch, r6-r8
loc_FFF7A25C:
  ; XREF IN: 0xFFF7A1C6(Code_Near_Jump), 0xFFF7A1CF(Code_Near_Jump)
  FFF7A25C  FB16FF            mov.l   #-1, r1
  FFF7A25F  3F6803            rtsd    #0Ch, r6-r8
loc_FFF7A262:
  ; XREF IN: 0xFFF7A255(Code_Near_Jump)
  FFF7A262  3F6803            rtsd    #0Ch, r6-r8
