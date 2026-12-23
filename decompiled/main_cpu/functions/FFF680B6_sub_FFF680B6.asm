; ============================================================================
; Function: sub_FFF680B6
; Address:  0xFFF680B6 - 0xFFF6822C (size=374 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF68461 (sub_FFF68448) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF64428 (sub_FFF64428) [Code_Near_Call]
;   -> 0xFFF67B96 (sub_FFF67B96) [Code_Near_Call]
;   -> 0xFFF64542 (sub_FFF64542) [Code_Near_Call]
;   -> 0xFFF13E5E (sub_FFF13E5E) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
;   -> 0xFFF660C9 (sub_FFF660C9) [Code_Near_Call]
;   -> 0xFFF67A8A (sub_FFF67A8A) [Code_Near_Call]
;   -> 0xFFF685EB (sub_FFF685EB) [Code_Near_Call]
; ============================================================================

sub_FFF680B6:
  ; XREF IN: 0xFFF68461(Code_Near_Call)
  FFF680B6  6E67              pushm   r6-r7
  FFF680B8  FB72B81A0000      mov.l   #byte_1AB8, r7  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF680BE  5875              movu.b  [r7], r5
  FFF680C0  EF16              mov.l   r1, r6
  FFF680C2  6115              cmp     #1, r5
  FFF680C4  2043              beq.b   loc_FFF68107  ; XREF OUT: 0xFFF68107:loc_FFF68107
  FFF680C6  B07D              movu.b  1[r7], r5
  FFF680C8  6105              cmp     #0, r5
  FFF680CA  213D              bne.b   loc_FFF68107  ; XREF OUT: 0xFFF68107:loc_FFF68107
  FFF680CC  FB32E11B0100      mov.l   #byte_11BE1, r3  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF680D2  5834              movu.b  [r3], r4
  FFF680D4  6104              cmp     #0, r4
  FFF680D6  12                beq.s   loc_FFF680E0  ; XREF OUT: 0xFFF680E0:loc_FFF680E0
  FFF680D7  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF680DD  F82401            mov.b   #1, [r2]
loc_FFF680E0:
  ; XREF IN: 0xFFF680D6(Code_Near_Jump)
  FFF680E0  6105              cmp     #0, r5
  FFF680E2  214D              bne.b   loc_FFF6812F  ; XREF OUT: 0xFFF6812F:loc_FFF6812F
  FFF680E4  FB421A1C0100      mov.l   #byte_11C1A, r4  ; XREF OUT: 0x00011C1A:byte_11C1A
  FFF680EA  5845              movu.b  [r4], r5
  FFF680EC  6105              cmp     #0, r5
  FFF680EE  2041              beq.b   loc_FFF6812F  ; XREF OUT: 0xFFF6812F:loc_FFF6812F
  FFF680F0  05FFC4FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF680F4  6101              cmp     #0, r1
  FFF680F6  2A39              bgt.b   loc_FFF6812F  ; XREF OUT: 0xFFF6812F:loc_FFF6812F
  FFF680F8  0530C3FF          bsr.a   sub_FFF64428  ; XREF OUT: 0xFFF64428:sub_FFF64428
  FFF680FC  FB421A1C0100      mov.l   #byte_11C1A, r4  ; XREF OUT: 0x00011C1A:byte_11C1A
  FFF68102  F84400            mov.b   #0, [r4]
  FFF68105  2E2A              bra.b   loc_FFF6812F  ; XREF OUT: 0xFFF6812F:loc_FFF6812F
loc_FFF68107:
  ; XREF IN: 0xFFF680C4(Code_Near_Jump), 0xFFF680CA(Code_Near_Jump)
  FFF68107  05E8C4FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF6810B  6101              cmp     #0, r1
  FFF6810D  2A22              bgt.b   loc_FFF6812F  ; XREF OUT: 0xFFF6812F:loc_FFF6812F
  FFF6810F  5B66              movu.b  r6, r6
  FFF68111  6106              cmp     #0, r6
  FFF68113  2128              bne.b   loc_FFF6813B  ; XREF OUT: 0xFFF6813B:loc_FFF6813B
  FFF68115  05DAC4FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF68119  6101              cmp     #0, r1
  FFF6811B  2011              beq.b   loc_FFF6812C  ; XREF OUT: 0xFFF6812C:loc_FFF6812C
  FFF6811D  FB32E11B0100      mov.l   #byte_11BE1, r3  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF68123  5835              movu.b  [r3], r5
  FFF68125  6115              cmp     #1, r5
  FFF68127  15                beq.s   loc_FFF6812C  ; XREF OUT: 0xFFF6812C:loc_FFF6812C
  FFF68128  6135              cmp     #3, r5
  FFF6812A  2111              bne.b   loc_FFF6813B  ; XREF OUT: 0xFFF6813B:loc_FFF6813B
loc_FFF6812C:
  ; XREF IN: 0xFFF6811B(Code_Near_Jump), 0xFFF68127(Code_Near_Jump)
  FFF6812C  396AFA            bsr.w   sub_FFF67B96  ; XREF OUT: 0xFFF67B96:sub_FFF67B96
loc_FFF6812F:
  ; XREF IN: 0xFFF680E2(Code_Near_Jump), 0xFFF680EE(Code_Near_Jump), 0xFFF680F6(Code_Near_Jump), 0xFFF68105(Code_Near_Jump), 0xFFF6810D(Code_Near_Jump)
  FFF6812F  FB42191C0100      mov.l   #byte_11C19, r4  ; XREF OUT: 0x00011C19:byte_11C19
  FFF68135  5845              movu.b  [r4], r5
  FFF68137  6105              cmp     #0, r5
  FFF68139  2023              beq.b   loc_FFF6815C  ; XREF OUT: 0xFFF6815C:loc_FFF6815C
loc_FFF6813B:
  ; XREF IN: 0xFFF68113(Code_Near_Jump), 0xFFF6812A(Code_Near_Jump)
  FFF6813B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68141  F056              bset    #6, [r5].b
  FFF68143  FB42191C0100      mov.l   #byte_11C19, r4  ; XREF OUT: 0x00011C19:byte_11C19
  FFF68149  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF6814F  F054              bset    #4, [r5].b
  FFF68151  F84400            mov.b   #0, [r4]
  FFF68154  F82401            mov.b   #1, [r2]
  FFF68157  F87500            mov.w   #0, [r7]
  FFF6815A  2E0E              bra.b   loc_FFF68168  ; XREF OUT: 0xFFF68168:loc_FFF68168
loc_FFF6815C:
  ; XREF IN: 0xFFF68139(Code_Near_Jump)
  FFF6815C  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF68162  5825              movu.b  [r2], r5
  FFF68164  6105              cmp     #0, r5
  FFF68166  2028              beq.b   loc_FFF6818E  ; XREF OUT: 0xFFF6818E:loc_FFF6818E
loc_FFF68168:
  ; XREF IN: 0xFFF6815A(Code_Near_Jump)
  FFF68168  0587C4FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF6816C  6101              cmp     #0, r1
  FFF6816E  2A20              bgt.b   loc_FFF6818E  ; XREF OUT: 0xFFF6818E:loc_FFF6818E
  FFF68170  05D2C3FF          bsr.a   sub_FFF64542  ; XREF OUT: 0xFFF64542:sub_FFF64542
  FFF68174  6605              mov.l   #0, r5
  FFF68176  FB32E11B0100      mov.l   #byte_11BE1, r3  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF6817C  FB22181C0100      mov.l   #byte_11C18, r2  ; XREF OUT: 0x00011C18:byte_11C18
  FFF68182  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF68188  C335              mov.b   r5, [r3]
  FFF6818A  C325              mov.b   r5, [r2]
  FFF6818C  C345              mov.b   r5, [r4]
loc_FFF6818E:
  ; XREF IN: 0xFFF68166(Code_Near_Jump), 0xFFF6816E(Code_Near_Jump)
  FFF6818E  FB22171C0100      mov.l   #byte_11C17, r2  ; XREF OUT: 0x00011C17:byte_11C17
  FFF68194  5825              movu.b  [r2], r5
  FFF68196  6105              cmp     #0, r5
  FFF68198  3A9100            beq.w   loc_FFF68229  ; XREF OUT: 0xFFF68229:loc_FFF68229
  FFF6819B  FB32E11B0100      mov.l   #byte_11BE1, r3  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF681A1  5835              movu.b  [r3], r5
  FFF681A3  6105              cmp     #0, r5
  FFF681A5  3B8400            bne.w   loc_FFF68229  ; XREF OUT: 0xFFF68229:loc_FFF68229
  FFF681A8  FB32B6CB0107      mov.l   #701CBB6h, r3
  FFF681AE  5C34              movu.w  [r3], r4
  FFF681B0  06C53401          cmp     2[r3].uw, r4
  FFF681B4  2175              bne.b   loc_FFF68229  ; XREF OUT: 0xFFF68229:loc_FFF68229
  FFF681B6  05A8BCFA          bsr.a   sub_FFF13E5E  ; XREF OUT: 0xFFF13E5E:sub_FFF13E5E
  FFF681BA  6101              cmp     #0, r1
  FFF681BC  216D              bne.b   loc_FFF68229  ; XREF OUT: 0xFFF68229:loc_FFF68229
  FFF681BE  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF681C4  5845              movu.b  [r4], r5
  FFF681C6  6105              cmp     #0, r5
  FFF681C8  2161              bne.b   loc_FFF68229  ; XREF OUT: 0xFFF68229:loc_FFF68229
  FFF681CA  FB22171C0100      mov.l   #byte_11C17, r2  ; XREF OUT: 0x00011C17:byte_11C17
  FFF681D0  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF681D6  F82400            mov.b   #0, [r2]
  FFF681D9  F55518            btst    #5, 18h[r5].b
  FFF681DC  17                beq.s   loc_FFF681E3  ; XREF OUT: 0xFFF681E3:loc_FFF681E3
  FFF681DD  39D8DF            bsr.w   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
  FFF681E0  3F6702            rtsd    #8, r6-r7
loc_FFF681E3:
  ; XREF IN: 0xFFF681DC(Code_Near_Jump)
  FFF681E3  39E6DE            bsr.w   sub_FFF660C9  ; XREF OUT: 0xFFF660C9:sub_FFF660C9
  FFF681E6  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF681EC  3E4500            mov.l   #0, 14h[r4]
  FFF681EF  399BF8            bsr.w   sub_FFF67A8A  ; XREF OUT: 0xFFF67A8A:sub_FFF67A8A
  FFF681F2  FB52D81A0000      mov.l   #byte_1AD8, r5  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF681F8  BADC              movu.w  16h[r5], r4
  FFF681FA  06C57402          cmp     4[r7].uw, r4
  FFF681FE  202B              beq.b   loc_FFF68229  ; XREF OUT: 0xFFF68229:loc_FFF68229
  FFF68200  FB52941B0000      mov.l   #byte_1B94, r5  ; XREF OUT: 0x00001B94:byte_1B94
  FFF68206  5C54              movu.w  [r5], r4
  FFF68208  6014              sub     #1, r4
  FFF6820A  5F44              movu.w  r4, r4
  FFF6820C  6134              cmp     #3, r4
  FFF6820E  2904              blt.b   loc_FFF68212  ; XREF OUT: 0xFFF68212:loc_FFF68212
  FFF68210  6624              mov.l   #2, r4
loc_FFF68212:
  ; XREF IN: 0xFFF6820E(Code_Near_Jump)
  FFF68212  EF45              mov.l   r4, r5
  FFF68214  7615C000          mul     #0C0h, r5
  FFF68218  FB22B01B0000      mov.l   #byte_1BB0, r2  ; XREF OUT: 0x00001BB0:byte_1BB0
  FFF6821E  4B52              add     r5, r2
  FFF68220  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF68226  39C503            bsr.w   sub_FFF685EB  ; XREF OUT: 0xFFF685EB:sub_FFF685EB
loc_FFF68229:
  ; XREF IN: 0xFFF68198(Code_Near_Jump), 0xFFF681A5(Code_Near_Jump), 0xFFF681B4(Code_Near_Jump), 0xFFF681BC(Code_Near_Jump), 0xFFF681C8(Code_Near_Jump), 0xFFF681FE(Code_Near_Jump)
  FFF68229  3F6702            rtsd    #8, r6-r7
