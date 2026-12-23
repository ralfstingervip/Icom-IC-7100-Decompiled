; ============================================================================
; Function: sub_FFF29139
; Address:  0xFFF29139 - 0xFFF2927C (size=323 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28EC7 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF29130 (sub_FFF28FBC) [Code_Near_Call]
; Callees (24):
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF6583C (sub_FFF6583C) [Code_Near_Call]
;   -> 0xFFF6586A (sub_FFF6586A) [Code_Near_Call]
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6BC1D (sub_FFF6BC1D) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF6F28E (sub_FFF6F28E) [Code_Near_Call]
;   -> 0xFFF6D9FB (sub_FFF6D9FB) [Code_Near_Call]
;   -> 0xFFF6FE0C (sub_FFF6FE0C) [Code_Near_Call]
;   -> 0xFFF661CF (sub_FFF661CF) [Code_Near_Call]
;   -> 0xFFF35CBE (sub_FFF35CBE) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF64B25 (sub_FFF64B25) [Code_Near_Call]
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF5E079 (sub_FFF5E079) [Code_Near_Call]
;   -> 0xFFF17626 (sub_FFF17626) [Code_Near_Call]
;   -> 0xFFF64DFE (sub_FFF64DFE) [Code_Near_Call]
;   -> 0xFFF6A2BA (sub_FFF6A2BA) [Code_Near_Call]
;   -> 0xFFF0C94B (sub_FFF0C94B) [Code_Near_Call]
; ============================================================================

sub_FFF29139:
  ; XREF IN: 0xFFF28EC7(Code_Near_Call), 0xFFF29130(Code_Near_Call)
  FFF29139  6080              sub     #8, sp
  FFF2913B  054C2204          bsr.a   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF2913F  FB5E11C008        mov.l   #byte_8C011, r5  ; XREF OUT: 0x0008C011:byte_8C011
  FFF29144  F15F20            bclr    #7, 20h[r5].b
  FFF29147  F057              bset    #7, [r5].b
  FFF29149  FB5E06C008        mov.l   #byte_8C006, r5  ; XREF OUT: 0x0008C006:byte_8C006
  FFF2914E  F15A20            bclr    #2, 20h[r5].b
  FFF29151  8101              mov.b   r1, 8+var_4[sp]
  FFF29153  F15820            bclr    #0, 20h[r5].b
  FFF29156  FB6E288008        mov.l   #WDT_TCSR_WINA, r6  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF2915B  6111              cmp     #1, r1
  FFF2915D  16                beq.s   loc_FFF29163  ; XREF OUT: 0xFFF29163:loc_FFF29163
  FFF2915E  6121              cmp     #2, r1
  FFF29160  3BDA00            bne.w   loc_FFF2923A  ; XREF OUT: 0xFFF2923A:loc_FFF2923A
loc_FFF29163:
  ; XREF IN: 0xFFF2915D(Code_Near_Jump)
  FFF29163  FB32E7DA0000      mov.l   #byte_DAE7, r3  ; XREF OUT: 0x0000DAE7:byte_DAE7
  FFF29169  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF2916F  F83400            mov.b   #0, [r3]
  FFF29172  F84401            mov.b   #1, [r4]
  FFF29175  05C7C603          bsr.a   sub_FFF6583C  ; XREF OUT: 0xFFF6583C:sub_FFF6583C
  FFF29179  05F1C603          bsr.a   sub_FFF6586A  ; XREF OUT: 0xFFF6586A:sub_FFF6586A
  FFF2917D  6612              mov.l   #1, r2
  FFF2917F  6601              mov.l   #0, r1
  FFF29181  0502D103          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF29185  05982A04          bsr.a   sub_FFF6BC1D  ; XREF OUT: 0xFFF6BC1D:sub_FFF6BC1D
  FFF29189  052CD003          bsr.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
  FFF2918D  05BC6004          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF29191  6601              mov.l   #0, r1
  FFF29193  05C06004          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF29197  6601              mov.l   #0, r1
  FFF29199  05274804          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF2919D  05F16004          bsr.a   sub_FFF6F28E  ; XREF OUT: 0xFFF6F28E:sub_FFF6F28E
  FFF291A1  055A4804          bsr.a   sub_FFF6D9FB  ; XREF OUT: 0xFFF6D9FB:sub_FFF6D9FB
  FFF291A5  05676C04          bsr.a   sub_FFF6FE0C  ; XREF OUT: 0xFFF6FE0C:sub_FFF6FE0C
  FFF291A9  FB72581C0100      mov.l   #byte_11C58, r7  ; XREF OUT: 0x00011C58:byte_11C58
loc_FFF291AF:
  ; XREF IN: 0xFFF29279(Code_Near_Jump)
  FFF291AF  0520D003          bsr.a   sub_FFF661CF  ; XREF OUT: 0xFFF661CF:sub_FFF661CF
  FFF291B3  6101              cmp     #0, r1
  FFF291B5  3AB400            beq.w   loc_FFF29269  ; XREF OUT: 0xFFF29269:loc_FFF29269
  FFF291B8  5874              movu.b  [r7], r4
  FFF291BA  6104              cmp     #0, r4
  FFF291BC  12                beq.s   loc_FFF291C6  ; XREF OUT: 0xFFF291C6:loc_FFF291C6
  FFF291BD  61F4              cmp     #0Fh, r4
  FFF291BF  17                beq.s   loc_FFF291C6  ; XREF OUT: 0xFFF291C6:loc_FFF291C6
  FFF291C0  75541B            cmp     #1Bh, r4
  FFF291C3  3BA600            bne.w   loc_FFF29269  ; XREF OUT: 0xFFF29269:loc_FFF29269
loc_FFF291C6:
  ; XREF IN: 0xFFF291BC(Code_Near_Jump), 0xFFF291BF(Code_Near_Jump)
  FFF291C6  66B1              mov.l   #0Bh, r1
  FFF291C8  05F6CA00          bsr.a   sub_FFF35CBE  ; XREF OUT: 0xFFF35CBE:sub_FFF35CBE
  FFF291CC  6101              cmp     #0, r1
  FFF291CE  3A9B00            beq.w   loc_FFF29269  ; XREF OUT: 0xFFF29269:loc_FFF29269
  FFF291D1  05589F03          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF291D5  6101              cmp     #0, r1
  FFF291D7  2B05              ble.b   loc_FFF291DC  ; XREF OUT: 0xFFF291DC:loc_FFF291DC
  FFF291D9  389000            bra.w   loc_FFF29269  ; XREF OUT: 0xFFF29269:loc_FFF29269
loc_FFF291DC:
  ; XREF IN: 0xFFF291D7(Code_Near_Jump)
  FFF291DC  0513B403          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF291E0  6101              cmp     #0, r1
  FFF291E2  2B05              ble.b   loc_FFF291E7  ; XREF OUT: 0xFFF291E7:loc_FFF291E7
  FFF291E4  388500            bra.w   loc_FFF29269  ; XREF OUT: 0xFFF29269:loc_FFF29269
loc_FFF291E7:
  ; XREF IN: 0xFFF291E2(Code_Near_Jump)
  FFF291E7  09                bra.s   loc_FFF291F0  ; XREF OUT: 0xFFF291F0:loc_FFF291F0
loc_FFF291E8:
  ; XREF IN: 0xFFF291F6(Code_Near_Jump)
  FFF291E8  053DB903          bsr.a   sub_FFF64B25  ; XREF OUT: 0xFFF64B25:sub_FFF64B25
  FFF291EC  050D9F01          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
loc_FFF291F0:
  ; XREF IN: 0xFFF291E7(Code_Near_Jump)
  FFF291F0  05972104          bsr.a   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF291F4  6111              cmp     #1, r1
  FFF291F6  20F2              beq.b   loc_FFF291E8  ; XREF OUT: 0xFFF291E8:loc_FFF291E8
  FFF291F8  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF291FE  EC45              mov.l   [r4], r5
  FFF29200  6115              cmp     #1, r5
  FFF29202  2138              bne.b   loc_FFF2923A  ; XREF OUT: 0xFFF2923A:loc_FFF2923A
  FFF29204  FB32E7DA0000      mov.l   #byte_DAE7, r3  ; XREF OUT: 0x0000DAE7:byte_DAE7
  FFF2920A  5835              movu.b  [r3], r5
  FFF2920C  6105              cmp     #0, r5
  FFF2920E  212C              bne.b   loc_FFF2923A  ; XREF OUT: 0xFFF2923A:loc_FFF2923A
  FFF29210  5875              movu.b  [r7], r5
  FFF29212  75551B            cmp     #1Bh, r5
  FFF29215  1F                bne.s   loc_FFF2921C  ; XREF OUT: 0xFFF2921C:loc_FFF2921C
  FFF29216  2E24              bra.b   loc_FFF2923A  ; XREF OUT: 0xFFF2923A:loc_FFF2923A
loc_FFF29218:
  ; XREF IN: 0xFFF29224(Code_Near_Jump)
  FFF29218  05E19E01          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
loc_FFF2921C:
  ; XREF IN: 0xFFF29215(Code_Near_Jump)
  FFF2921C  EF01              mov.l   sp, r1
  FFF2921E  055F5003          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF29222  6101              cmp     #0, r1
  FFF29224  21F4              bne.b   loc_FFF29218  ; XREF OUT: 0xFFF29218:loc_FFF29218
  FFF29226  05534E03          bsr.a   sub_FFF5E079  ; XREF OUT: 0xFFF5E079:sub_FFF5E079
  FFF2922A  0D                bra.s   loc_FFF2922F  ; XREF OUT: 0xFFF2922F:loc_FFF2922F
loc_FFF2922B:
  ; XREF IN: 0xFFF29238(Code_Near_Jump)
  FFF2922B  05CE9E01          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
loc_FFF2922F:
  ; XREF IN: 0xFFF2922A(Code_Near_Jump)
  FFF2922F  EF01              mov.l   sp, r1
  FFF29231  054C5003          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF29235  755116            cmp     #16h, r1
  FFF29238  20F3              beq.b   loc_FFF2922B  ; XREF OUT: 0xFFF2922B:loc_FFF2922B
loc_FFF2923A:
  ; XREF IN: 0xFFF29160(Code_Near_Jump), 0xFFF29202(Code_Near_Jump), 0xFFF2920E(Code_Near_Jump), 0xFFF29216(Code_Near_Jump)
  FFF2923A  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF29240  5845              movu.b  [r4], r5
  FFF29242  6105              cmp     #0, r5
  FFF29244  1D                bne.s   loc_FFF29249  ; XREF OUT: 0xFFF29249:loc_FFF29249
  FFF29245  05E1E3FE          bsr.a   sub_FFF17626  ; XREF OUT: 0xFFF17626:sub_FFF17626
loc_FFF29249:
  ; XREF IN: 0xFFF29244(Code_Near_Jump)
  FFF29249  FB5E88C208        mov.l   #FLASH_FMODR, r5  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFF2924E  3C5102            mov.b   #2, 1[r5]
  FFF29251  7FB8              clrpsw  i
loc_FFF29253:
  ; XREF IN: 0xFFF29258(Code_Near_Jump)
  FFF29253  FD6A05            mvfc    psw, r5
  FFF29256  7D05              btst    #10h, r5
  FFF29258  21FB              bne.b   loc_FFF29253  ; XREF OUT: 0xFFF29253:loc_FFF29253
  FFF2925A  F869FFA5          mov.w   #-5A01h, [r6]
  FFF2925E  F869FE5A          mov.w   #5AFEh, [r6]
  FFF29262  F969015F5A        mov.w   #5A5Fh, 2[r6]
loc_FFF29267:
  ; XREF IN: 0xFFF29267(Code_Near_Jump)
  FFF29267  2E00              bra.b   loc_FFF29267  ; XREF OUT: 0xFFF29267:loc_FFF29267
loc_FFF29269:
  ; XREF IN: 0xFFF291B5(Code_Near_Jump), 0xFFF291C3(Code_Near_Jump), 0xFFF291CE(Code_Near_Jump), 0xFFF291D9(Code_Near_Jump), 0xFFF291E4(Code_Near_Jump)
  FFF29269  05909E01          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF2926D  0591BB03          bsr.a   sub_FFF64DFE  ; XREF OUT: 0xFFF64DFE:sub_FFF64DFE
  FFF29271  05491004          bsr.a   sub_FFF6A2BA  ; XREF OUT: 0xFFF6A2BA:sub_FFF6A2BA
  FFF29275  05D636FE          bsr.a   sub_FFF0C94B  ; XREF OUT: 0xFFF0C94B:sub_FFF0C94B
  FFF29279  3836FF            bra.w   loc_FFF291AF  ; XREF OUT: 0xFFF291AF:loc_FFF291AF
