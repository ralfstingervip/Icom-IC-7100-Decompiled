; ============================================================================
; Function: sub_FFF560FE
; Address:  0xFFF560FE - 0xFFF5610E (size=314 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF2F9F6 (sub_FFF2F9C5) [Code_Near_Call]
;   <- 0xFFF33463 (sub_FFF33411) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF55E94 (sub_FFF55E94) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF560FE..0xFFF5610E ---
sub_FFF560FE:
  ; XREF IN: 0xFFF2F9F6(Code_Near_Call), 0xFFF33463(Code_Near_Call)
  FFF560FE  5B33              movu.b  r3, r3
  FFF56100  5B44              movu.b  r4, r4
  FFF56102  6103              cmp     #0, r3
  FFF56104  1D                bne.s   loc_FFF56109  ; XREF OUT: 0xFFF56109:loc_FFF56109
  FFF56105  EF43              mov.l   r4, r3
  FFF56107  2E9E              bra.b   loc_FFF560A5  ; XREF OUT: 0xFFF560A5:loc_FFF560A5
loc_FFF56109:
  ; XREF IN: 0xFFF56104(Code_Near_Jump)
  FFF56109  EF43              mov.l   r4, r3
  FFF5610B  38C9FE            bra.w   loc_FFF55FD4  ; XREF OUT: 0xFFF55FD4:loc_FFF55FD4
; --- Chunk 0xFFF55FD4..0xFFF560FE ---
loc_FFF55FD4:
  ; XREF IN: 0xFFF5610B(Code_Near_Jump)
  FFF55FD4  6E68              pushm   r6-r8
  FFF55FD6  6080              sub     #8, sp
  FFF55FD8  5B33              movu.b  r3, r3
  FFF55FDA  EF28              mov.l   r2, r8
  FFF55FDC  EF17              mov.l   r1, r7
  FFF55FDE  6103              cmp     #0, r3
  FFF55FE0  3B9000            bne.w   loc_FFF56070  ; XREF OUT: 0xFFF56070:loc_FFF56070
  FFF55FE3  C5870809          mov.b   8[r8], 9[r7]
  FFF55FE7  718204            add     #4, r8, r2
  FFF55FEA  710104            add     #14h+var_10, sp, r1
  FFF55FED  39A7FE            bsr.w   sub_FFF55E94  ; XREF OUT: 0xFFF55E94:sub_FFF55E94
  FFF55FF0  6101              cmp     #0, r1
  FFF55FF2  206E              beq.b   loc_FFF56060  ; XREF OUT: 0xFFF56060:loc_FFF56060
  FFF55FF4  598502            movu.b  2[r8], r5
  FFF55FF7  6606              mov.l   #0, r6
  FFF55FF9  7151D0            add     #-30h, r5, r1
  FFF55FFC  63A1              mul     #0Ah, r1
  FFF55FFE  498103            add     3[r8], r1
  FFF56001  7211D100          add     #0D1h, r1, r1
  FFF56005  5B11              movu.b  r1, r1
  FFF56007  75513B            cmp     #3Bh, r1 ; ';'
  FFF5600A  2B06              ble.b   loc_FFF56010  ; XREF OUT: 0xFFF56010:loc_FFF56010
  FFF5600C  6601              mov.l   #0, r1
  FFF5600E  6616              mov.l   #1, r6
loc_FFF56010:
  ; XREF IN: 0xFFF5600A(Code_Near_Jump)
  FFF56010  05B949FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF56014  FD8415            shlr    #4, r1, r5
  FFF56017  715530            add     #30h, r5, r5 ; '0'
  FFF5601A  64F1              and     #0Fh, r1
  FFF5601C  8085              mov.b   r5, 14h+var_12[sp]
  FFF5601E  711530            add     #30h, r1, r5 ; '0'
  FFF56021  808D              mov.b   r5, 14h+var_11[sp]
  FFF56023  6106              cmp     #0, r6
  FFF56025  2038              beq.b   loc_FFF5605D  ; XREF OUT: 0xFFF5605D:loc_FFF5605D
  FFF56027  5885              movu.b  [r8], r5
  FFF56029  7151D0            add     #-30h, r5, r1
  FFF5602C  63A1              mul     #0Ah, r1
  FFF5602E  498101            add     1[r8], r1
  FFF56031  7211D100          add     #0D1h, r1, r1
  FFF56035  5B11              movu.b  r1, r1
  FFF56037  75515A            cmp     #5Ah, r1 ; 'Z'
  FFF5603A  230F              bltu.b  loc_FFF56049  ; XREF OUT: 0xFFF56049:loc_FFF56049
  FFF5603C  F909013030        mov.w   #3030h, 14h+var_12[sp]
  FFF56041  F909023030        mov.w   #3030h, 14h+var_10[sp]
  FFF56046  75415A            mov.l   #5Ah, r1 ; 'Z'
loc_FFF56049:
  ; XREF IN: 0xFFF5603A(Code_Near_Jump)
  FFF56049  058049FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5604D  FD8415            shlr    #4, r1, r5
  FFF56050  715530            add     #30h, r5, r5 ; '0'
  FFF56053  64F1              and     #0Fh, r1
  FFF56055  C305              mov.b   r5, 14h+var_14[sp]
  FFF56057  711530            add     #30h, r1, r5 ; '0'
  FFF5605A  800D              mov.b   r5, 14h+var_13[sp]
  FFF5605C  0E                bra.s   loc_FFF56062  ; XREF OUT: 0xFFF56062:loc_FFF56062
loc_FFF5605D:
  ; XREF IN: 0xFFF56025(Code_Near_Jump)
  FFF5605D  D080              mov.w   [r8], 14h+var_14[sp]
  FFF5605F  0B                bra.s   loc_FFF56062  ; XREF OUT: 0xFFF56062:loc_FFF56062
loc_FFF56060:
  ; XREF IN: 0xFFF55FF2(Code_Near_Jump)
  FFF56060  E080              mov.l   [r8], 14h+var_14[sp]
loc_FFF56062:
  ; XREF IN: 0xFFF5605C(Code_Near_Jump), 0xFFF5605F(Code_Near_Jump)
  FFF56062  5805              movu.b  14h+var_14[sp], r5
  FFF56064  C375              mov.b   r5, [r7]
  FFF56066  755530            cmp     #30h, r5 ; '0'
  FFF56069  211C              bne.b   loc_FFF56085  ; XREF OUT: 0xFFF56085:loc_FFF56085
  FFF5606B  F87420            mov.b   #20h, [r7] ; ' '
  FFF5606E  2E17              bra.b   loc_FFF56085  ; XREF OUT: 0xFFF56085:loc_FFF56085
loc_FFF56070:
  ; XREF IN: 0xFFF55FE0(Code_Near_Jump)
  FFF56070  F8722DE02D2D      mov.l   #2D2DE02Dh, [r7]
  FFF56076  F972012D2DE12D    mov.l   #2DE12D2Dh, 4[r7]
  FFF5607D  F979042DE2        mov.w   #-1DD3h, 8[r7]
  FFF56082  3F6805            rtsd    #14h, r6-r8
loc_FFF56085:
  ; XREF IN: 0xFFF56069(Code_Near_Jump), 0xFFF5606E(Code_Near_Jump)
  FFF56085  C5070101          mov.b   14h+var_13[sp], 1[r7]
  FFF56089  3C72E0            mov.b   #-20h, 2[r7]
  FFF5608C  C5070203          mov.b   14h+var_12[sp], 3[r7]
  FFF56090  C5070304          mov.b   14h+var_11[sp], 4[r7]
  FFF56094  3C75E1            mov.b   #-1Fh, 5[r7]
  FFF56097  C5070406          mov.b   14h+var_10[sp], 6[r7]
  FFF5609B  C5070507          mov.b   14h+var_F[sp], 7[r7]
  FFF5609F  3C78E2            mov.b   #-1Eh, 8[r7]
  FFF560A2  3F6805            rtsd    #14h, r6-r8
loc_FFF560A5:
  ; XREF IN: 0xFFF56107(Code_Near_Jump)
  FFF560A5  7EA6              push.l  r6
  FFF560A7  6080              sub     #8, sp
  FFF560A9  5B33              movu.b  r3, r3
  FFF560AB  EF16              mov.l   r1, r6
  FFF560AD  6103              cmp     #0, r3
  FFF560AF  211A              bne.b   loc_FFF560C9  ; XREF OUT: 0xFFF560C9:loc_FFF560C9
  FFF560B1  C5260809          mov.b   8[r2], 9[r6]
  FFF560B5  EF01              mov.l   sp, r1
  FFF560B7  6663              mov.l   #6, r3
  FFF560B9  7F8F              smovf
  FFF560BB  5805              movu.b  20h+var_20[sp], r5
  FFF560BD  C365              mov.b   r5, [r6]
  FFF560BF  755530            cmp     #30h, r5 ; '0'
  FFF560C2  211C              bne.b   loc_FFF560DE  ; XREF OUT: 0xFFF560DE:loc_FFF560DE
  FFF560C4  F86420            mov.b   #20h, [r6] ; ' '
  FFF560C7  2E17              bra.b   loc_FFF560DE  ; XREF OUT: 0xFFF560DE:loc_FFF560DE
loc_FFF560C9:
  ; XREF IN: 0xFFF560AF(Code_Near_Jump)
  FFF560C9  F8622DE02D2D      mov.l   #2D2DE02Dh, [r6]
  FFF560CF  F962012D2D2E2D    mov.l   #2D2E2D2Dh, 4[r6]
  FFF560D6  F969042DE1        mov.w   #-1ED3h, 8[r6]
  FFF560DB  3F6603            rtsd    #0Ch, r6-r6
loc_FFF560DE:
  ; XREF IN: 0xFFF560C2(Code_Near_Jump), 0xFFF560C7(Code_Near_Jump)
  FFF560DE  C5060101          mov.b   20h+var_1F[sp], 1[r6]
  FFF560E2  3C62E0            mov.b   #-20h, 2[r6]
  FFF560E5  C5060203          mov.b   20h+var_1E[sp], 3[r6]
  FFF560E9  C5060304          mov.b   20h+var_1D[sp], 4[r6]
  FFF560ED  3C652E            mov.b   #2Eh, 5[r6] ; '.'
  FFF560F0  C5060406          mov.b   20h+var_1C[sp], 6[r6]
  FFF560F4  C5060507          mov.b   20h+var_1B[sp], 7[r6]
  FFF560F8  3C68E1            mov.b   #-1Fh, 8[r6]
  FFF560FB  3F6603            rtsd    #0Ch, r6-r6
