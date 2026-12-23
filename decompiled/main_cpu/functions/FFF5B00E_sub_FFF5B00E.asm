; ============================================================================
; Function: sub_FFF5B00E
; Address:  0xFFF5B00E - 0xFFF5B185 (size=375 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF549C4 (sub_FFF54998) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5B47E (sub_FFF5B47E) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF5BC09 (sub_FFF5BC09) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF5B00E:
  ; XREF IN: 0xFFF549C4(Code_Near_Call)
  FFF5B00E  6E6D              pushm   r6-r13
  FFF5B010  7100E0            add     #-20h, sp, sp
  FFF5B013  5B11              movu.b  r1, r1
  FFF5B015  EF46              mov.l   r4, r6
  FFF5B017  EF3F              mov.l   r3, r15
  FFF5B019  EF29              mov.l   r2, r9
  FFF5B01B  3C8800            mov.b   #0, 20h+var_8[sp]
  FFF5B01E  6121              cmp     #2, r1
  FFF5B020  3B6001            bne.w   loc_FFF5B180  ; XREF OUT: 0xFFF5B180:loc_FFF5B180
  FFF5B023  FB5232690000      mov.l   #byte_6932, r5  ; XREF OUT: 0x00006932:byte_6932
  FFF5B029  5C57              movu.w  [r5], r7
  FFF5B02B  58F3              movu.b  [r15], r3
  FFF5B02D  59F501            movu.b  1[r15], r5
  FFF5B030  771340420F        mul     #0F4240h, r3
  FFF5B035  7715A08601        mul     #186A0h, r5
  FFF5B03A  4B53              add     r5, r3
  FFF5B03C  59F502            movu.b  2[r15], r5
  FFF5B03F  59F403            movu.b  3[r15], r4
  FFF5B042  76151027          mul     #2710h, r5
  FFF5B046  7614E803          mul     #3E8h, r4
  FFF5B04A  4B45              add     r4, r5
  FFF5B04C  59F404            movu.b  4[r15], r4
  FFF5B04F  660D              mov.l   #0, r13
  FFF5B051  751464            mul     #64h, r4 ; 'd'
  FFF5B054  4B45              add     r4, r5
  FFF5B056  59F405            movu.b  5[r15], r4
  FFF5B059  63A4              mul     #0Ah, r4
  FFF5B05B  4B45              add     r4, r5
  FFF5B05D  7355E0DCF7        add     #-82320h, r5, r5
  FFF5B062  49F506            add     6[r15], r5
  FFF5B065  4B53              add     r5, r3
  FFF5B067  7033D055DAFC      add     #-325AA30h, r3, r3
  FFF5B06D  E303              mov.l   r3, 20h+var_20[sp]
  FFF5B06F  59F508            movu.b  8[r15], r5
  FFF5B072  75554E            cmp     #4Eh, r5 ; 'N'
  FFF5B075  15                beq.s   loc_FFF5B07A  ; XREF OUT: 0xFFF5B07A:loc_FFF5B07A
  FFF5B076  7E13              neg     r3
  FFF5B078  E303              mov.l   r3, 20h+var_20[sp]
loc_FFF5B07A:
  ; XREF IN: 0xFFF5B075(Code_Near_Jump)
  FFF5B07A  5863              movu.b  [r6], r3
  FFF5B07C  B06D              movu.b  1[r6], r5
  FFF5B07E  741380969800      mul     #989680h, r3
  FFF5B084  771540420F        mul     #0F4240h, r5
  FFF5B089  4B53              add     r5, r3
  FFF5B08B  B0E5              movu.b  2[r6], r5
  FFF5B08D  B164              movu.b  4[r6], r4
  FFF5B08F  7715A08601        mul     #186A0h, r5
  FFF5B094  4B53              add     r5, r3
  FFF5B096  B0ED              movu.b  3[r6], r5
  FFF5B098  76151027          mul     #2710h, r5
  FFF5B09C  7614E803          mul     #3E8h, r4
  FFF5B0A0  4B45              add     r4, r5
  FFF5B0A2  B16C              movu.b  5[r6], r4
  FFF5B0A4  751464            mul     #64h, r4 ; 'd'
  FFF5B0A7  4B45              add     r4, r5
  FFF5B0A9  B1E4              movu.b  6[r6], r4
  FFF5B0AB  63A4              mul     #0Ah, r4
  FFF5B0AD  4B45              add     r4, r5
  FFF5B0AF  7355E0DCF7        add     #-82320h, r5, r5
  FFF5B0B4  496507            add     7[r6], r5
  FFF5B0B7  4B53              add     r5, r3
  FFF5B0B9  7033D01D3EE0      add     #-1FC1E230h, r3, r3
  FFF5B0BF  A00B              mov.l   r3, 20h+var_1C[sp]
  FFF5B0C1  B26D              movu.b  9[r6], r5
  FFF5B0C3  755545            cmp     #45h, r5 ; 'E'
  FFF5B0C6  15                beq.s   loc_FFF5B0CB  ; XREF OUT: 0xFFF5B0CB:loc_FFF5B0CB
  FFF5B0C7  7E13              neg     r3
  FFF5B0C9  A00B              mov.l   r3, 20h+var_1C[sp]
loc_FFF5B0CB:
  ; XREF IN: 0xFFF5B0C6(Code_Near_Jump)
  FFF5B0CB  7403C0AB76FF      cmp     #-895440h, r3
  FFF5B0D1  290A              blt.b   loc_FFF5B0DB  ; XREF OUT: 0xFFF5B0DB:loc_FFF5B0DB
  FFF5B0D3  740340548900      cmp     #895440h, r3
  FFF5B0D9  2B08              ble.b   loc_FFF5B0E1  ; XREF OUT: 0xFFF5B0E1:loc_FFF5B0E1
loc_FFF5B0DB:
  ; XREF IN: 0xFFF5B0D1(Code_Near_Jump)
  FFF5B0DB  FBD200974901      mov.l   #1499700h, r13
loc_FFF5B0E1:
  ; XREF IN: 0xFFF5B0D9(Code_Near_Jump)
  FFF5B0E1  EF01              mov.l   sp, r1
  FFF5B0E3  399B03            bsr.w   sub_FFF5B47E  ; XREF OUT: 0xFFF5B47E:sub_FFF5B47E
  FFF5B0E6  710104            add     #20h+var_1C, sp, r1
  FFF5B0E9  399503            bsr.w   sub_FFF5B47E  ; XREF OUT: 0xFFF5B47E:sub_FFF5B47E
  FFF5B0EC  EC05              mov.l   20h+var_20[sp], r5
  FFF5B0EE  FF0F75            sub     r7, r5, r15
  FFF5B0F1  4B75              add     r7, r5
  FFF5B0F3  A10D              mov.l   r5, 20h+var_C[sp]
  FFF5B0F5  A80D              mov.l   20h+var_1C[sp], r5
  FFF5B0F7  E70F07            mov.l   r15, 20h+var_4[sp]
  FFF5B0FA  FF0B75            sub     r7, r5, r11
  FFF5B0FD  2604              bpz.b   loc_FFF5B101  ; XREF OUT: 0xFFF5B101:loc_FFF5B101
  FFF5B0FF  4BDB              add     r13, r11
loc_FFF5B101:
  ; XREF IN: 0xFFF5B0FD(Code_Near_Jump)
  FFF5B101  FF2A57            add     r5, r7, r10
  FFF5B104  2604              bpz.b   loc_FFF5B108  ; XREF OUT: 0xFFF5B108:loc_FFF5B108
  FFF5B106  4BDA              add     r13, r10
loc_FFF5B108:
  ; XREF IN: 0xFFF5B104(Code_Near_Jump)
  FFF5B108  5B99              movu.b  r9, r9
  FFF5B10A  6109              cmp     #0, r9
  FFF5B10C  1F                bne.s   loc_FFF5B113  ; XREF OUT: 0xFFF5B113:loc_FFF5B113
  FFF5B10D  75471A            mov.l   #1Ah, r7
  FFF5B110  EF78              mov.l   r7, r8
  FFF5B112  0E                bra.s   loc_FFF5B118  ; XREF OUT: 0xFFF5B118:loc_FFF5B118
loc_FFF5B113:
  ; XREF IN: 0xFFF5B10C(Code_Near_Jump)
  FFF5B113  6608              mov.l   #0, r8
  FFF5B115  7197FF            add     #-1, r9, r7
loc_FFF5B118:
  ; XREF IN: 0xFFF5B112(Code_Near_Jump), 0xFFF5B17E(Code_Near_Jump)
  FFF5B118  5B71              movu.b  r7, r1
  FFF5B11A  05560A00          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5B11E  6101              cmp     #0, r1
  FFF5B120  2056              beq.b   loc_FFF5B176  ; XREF OUT: 0xFFF5B176:loc_FFF5B176
  FFF5B122  E70804            mov.l   r8, 20h+var_10[sp]
  FFF5B125  ED0805            mov.l   20h+var_C[sp], r8
  FFF5B128  6609              mov.l   #0, r9
  FFF5B12A  EF1C              mov.l   r1, r12
  FFF5B12C  2E43              bra.b   loc_FFF5B16F  ; XREF OUT: 0xFFF5B16F:loc_FFF5B16F
loc_FFF5B12E:
  ; XREF IN: 0xFFF5B171(Code_Near_Jump)
  FFF5B12E  05C9ABFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5B132  5B73              movu.b  r7, r3
  FFF5B134  EF94              mov.l   r9, r4
  FFF5B136  710108            add     #20h+var_18, sp, r1
  FFF5B139  71020C            add     #20h+var_14, sp, r2
  FFF5B13C  05CD0A00          bsr.a   sub_FFF5BC09  ; XREF OUT: 0xFFF5BC09:sub_FFF5BC09
  FFF5B140  EF16              mov.l   r1, r6
  FFF5B142  05D2ABFD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5B146  6106              cmp     #0, r6
  FFF5B148  202B              beq.b   loc_FFF5B173  ; XREF OUT: 0xFFF5B173:loc_FFF5B173
  FFF5B14A  A88C              mov.l   20h+var_14[sp], r4
  FFF5B14C  6104              cmp     #0, r4
  FFF5B14E  2806              bge.b   loc_FFF5B154  ; XREF OUT: 0xFFF5B154:loc_FFF5B154
  FFF5B150  4BD4              add     r13, r4
  FFF5B152  A08C              mov.l   r4, 20h+var_14[sp]
loc_FFF5B154:
  ; XREF IN: 0xFFF5B14E(Code_Near_Jump)
  FFF5B154  A885              mov.l   20h+var_18[sp], r5
  FFF5B156  06850507          cmp     20h+var_4[sp].l, r5
  FFF5B15A  2913              blt.b   loc_FFF5B16D  ; XREF OUT: 0xFFF5B16D:loc_FFF5B16D
  FFF5B15C  4785              cmp     r8, r5
  FFF5B15E  2A0F              bgt.b   loc_FFF5B16D  ; XREF OUT: 0xFFF5B16D:loc_FFF5B16D
  FFF5B160  47B4              cmp     r11, r4
  FFF5B162  290B              blt.b   loc_FFF5B16D  ; XREF OUT: 0xFFF5B16D:loc_FFF5B16D
  FFF5B164  47A4              cmp     r10, r4
  FFF5B166  2A07              bgt.b   loc_FFF5B16D  ; XREF OUT: 0xFFF5B16D:loc_FFF5B16D
  FFF5B168  3C8801            mov.b   #1, 20h+var_8[sp]
  FFF5B16B  2E15              bra.b   loc_FFF5B180  ; XREF OUT: 0xFFF5B180:loc_FFF5B180
loc_FFF5B16D:
  ; XREF IN: 0xFFF5B15A(Code_Near_Jump), 0xFFF5B15E(Code_Near_Jump), 0xFFF5B162(Code_Near_Jump), 0xFFF5B166(Code_Near_Jump)
  FFF5B16D  6219              add     #1, r9
loc_FFF5B16F:
  ; XREF IN: 0xFFF5B12C(Code_Near_Jump)
  FFF5B16F  47C9              cmp     r12, r9
  FFF5B171  29BD              blt.b   loc_FFF5B12E  ; XREF OUT: 0xFFF5B12E:loc_FFF5B12E
loc_FFF5B173:
  ; XREF IN: 0xFFF5B148(Code_Near_Jump)
  FFF5B173  ED0804            mov.l   20h+var_10[sp], r8
loc_FFF5B176:
  ; XREF IN: 0xFFF5B120(Code_Near_Jump)
  FFF5B176  5B85              movu.b  r8, r5
  FFF5B178  6017              sub     #1, r7
  FFF5B17A  6018              sub     #1, r8
  FFF5B17C  6105              cmp     #0, r5
  FFF5B17E  219A              bne.b   loc_FFF5B118  ; XREF OUT: 0xFFF5B118:loc_FFF5B118
loc_FFF5B180:
  ; XREF IN: 0xFFF5B020(Code_Near_Jump), 0xFFF5B16B(Code_Near_Jump)
  FFF5B180  B601              movu.b  20h+var_8[sp], r1
  FFF5B182  3F6D10            rtsd    #40h, r6-r13
