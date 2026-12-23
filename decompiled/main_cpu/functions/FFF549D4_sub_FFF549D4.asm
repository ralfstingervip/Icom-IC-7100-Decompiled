; ============================================================================
; Function: sub_FFF549D4
; Address:  0xFFF549D4 - 0xFFF54BD1 (size=509 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E1B (sub_FFF28C7C) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF24E64 (sub_FFF24E64) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF24E94 (sub_FFF24E94) [Code_Near_Call]
;   -> 0xFFF24E5B (sub_FFF24E5B) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
; ============================================================================

sub_FFF549D4:
  ; XREF IN: 0xFFF28E1B(Code_Near_Call)
  FFF549D4  6E67              pushm   r6-r7
  FFF549D6  6040              sub     #4, sp
  FFF549D8  6603              mov.l   #0, r3
  FFF549DA  EF01              mov.l   sp, r1
  FFF549DC  EF32              mov.l   r3, r2
  FFF549DE  05451B00          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF549E2  5805              movu.b  4+var_4[sp], r5
  FFF549E4  6105              cmp     #0, r5
  FFF549E6  2114              bne.b   loc_FFF549FA  ; XREF OUT: 0xFFF549FA:loc_FFF549FA
  FFF549E8  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF549EE  5875              movu.b  [r7], r5
  FFF549F0  6105              cmp     #0, r5
  FFF549F2  3A9501            beq.w   loc_FFF54B87  ; XREF OUT: 0xFFF54B87:loc_FFF54B87
  FFF549F5  F87400            mov.b   #0, [r7]
  FFF549F8  2E62              bra.b   loc_FFF54A5A  ; XREF OUT: 0xFFF54A5A:loc_FFF54A5A
loc_FFF549FA:
  ; XREF IN: 0xFFF549E6(Code_Near_Jump)
  FFF549FA  6125              cmp     #2, r5
  FFF549FC  3BC700            bne.w   loc_FFF54AC3  ; XREF OUT: 0xFFF54AC3:loc_FFF54AC3
  FFF549FF  FB42E8F10000      mov.l   #byte_F1E8, r4  ; XREF OUT: 0x0000F1E8:byte_F1E8
  FFF54A05  5845              movu.b  [r4], r5
  FFF54A07  6105              cmp     #0, r5
  FFF54A09  205C              beq.b   loc_FFF54A65  ; XREF OUT: 0xFFF54A65:loc_FFF54A65
  FFF54A0B  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54A11  F454              btst    #4, [r5].b
  FFF54A13  FCDB52            scgeu.l r5
  FFF54A16  214F              bne.b   loc_FFF54A65  ; XREF OUT: 0xFFF54A65:loc_FFF54A65
  FFF54A18  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54A1E  595526            movu.b  26h[r5], r5
  FFF54A21  6105              cmp     #0, r5
  FFF54A23  2042              beq.b   loc_FFF54A65  ; XREF OUT: 0xFFF54A65:loc_FFF54A65
  FFF54A25  FBF2E7F10000      mov.l   #byte_F1E7, r15  ; XREF OUT: 0x0000F1E7:byte_F1E7
  FFF54A2B  58F5              movu.b  [r15], r5
  FFF54A2D  FB32D6E90000      mov.l   #byte_E9D6, r3  ; XREF OUT: 0x0000E9D6:byte_E9D6
  FFF54A33  F83496            mov.b   #-6Ah, [r3]
  FFF54A36  6105              cmp     #0, r5
  FFF54A38  3B4F01            bne.w   loc_FFF54B87  ; XREF OUT: 0xFFF54B87:loc_FFF54B87
  FFF54A3B  754115            mov.l   #15h, r1
  FFF54A3E  059211FB          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF54A42  6611              mov.l   #1, r1
  FFF54A44  052004FD          bsr.a   sub_FFF24E64  ; XREF OUT: 0xFFF24E64:sub_FFF24E64
  FFF54A48  FBF2E7F10000      mov.l   #byte_F1E7, r15  ; XREF OUT: 0x0000F1E7:byte_F1E7
  FFF54A4E  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54A54  F8F401            mov.b   #1, [r15]
  FFF54A57  F87402            mov.b   #2, [r7]
loc_FFF54A5A:
  ; XREF IN: 0xFFF549F8(Code_Near_Jump)
  FFF54A5A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF54A60  F054              bset    #4, [r5].b
  FFF54A62  382501            bra.w   loc_FFF54B87  ; XREF OUT: 0xFFF54B87:loc_FFF54B87
loc_FFF54A65:
  ; XREF IN: 0xFFF54A09(Code_Near_Jump), 0xFFF54A16(Code_Near_Jump), 0xFFF54A23(Code_Near_Jump)
  FFF54A65  FB32D6E90000      mov.l   #byte_E9D6, r3  ; XREF OUT: 0x0000E9D6:byte_E9D6
  FFF54A6B  5835              movu.b  [r3], r5
  FFF54A6D  6105              cmp     #0, r5
  FFF54A6F  3B2101            bne.w   loc_FFF54B90  ; XREF OUT: 0xFFF54B90:loc_FFF54B90
  FFF54A72  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54A78  F454              btst    #4, [r5].b
  FFF54A7A  3B1601            bne.w   loc_FFF54B90  ; XREF OUT: 0xFFF54B90:loc_FFF54B90
  FFF54A7D  595526            movu.b  26h[r5], r5
  FFF54A80  6105              cmp     #0, r5
  FFF54A82  201A              beq.b   loc_FFF54A9C  ; XREF OUT: 0xFFF54A9C:loc_FFF54A9C
  FFF54A84  FB52D2E90000      mov.l   #byte_E9D2, r5  ; XREF OUT: 0x0000E9D2:byte_E9D2
  FFF54A8A  5855              movu.b  [r5], r5
  FFF54A8C  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF54A8F  2505              bleu.b  loc_FFF54A94  ; XREF OUT: 0xFFF54A94:loc_FFF54A94
  FFF54A91  38FF00            bra.w   loc_FFF54B90  ; XREF OUT: 0xFFF54B90:loc_FFF54B90
loc_FFF54A94:
  ; XREF IN: 0xFFF54A8F(Code_Near_Jump)
  FFF54A94  39A203            bsr.w   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF54A97  6101              cmp     #0, r1
  FFF54A99  3BF700            bne.w   loc_FFF54B90  ; XREF OUT: 0xFFF54B90:loc_FFF54B90
loc_FFF54A9C:
  ; XREF IN: 0xFFF54A82(Code_Near_Jump)
  FFF54A9C  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54AA2  5875              movu.b  [r7], r5
  FFF54AA4  FBF2E7F10000      mov.l   #byte_F1E7, r15  ; XREF OUT: 0x0000F1E7:byte_F1E7
  FFF54AAA  F8F400            mov.b   #0, [r15]
  FFF54AAD  6105              cmp     #0, r5
  FFF54AAF  200D              beq.b   loc_FFF54ABC  ; XREF OUT: 0xFFF54ABC:loc_FFF54ABC
  FFF54AB1  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF54AB7  F054              bset    #4, [r5].b
  FFF54AB9  F87400            mov.b   #0, [r7]
loc_FFF54ABC:
  ; XREF IN: 0xFFF54AAF(Code_Near_Jump)
  FFF54ABC  05D803FD          bsr.a   sub_FFF24E94  ; XREF OUT: 0xFFF24E94:sub_FFF24E94
  FFF54AC0  38D000            bra.w   loc_FFF54B90  ; XREF OUT: 0xFFF54B90:loc_FFF54B90
loc_FFF54AC3:
  ; XREF IN: 0xFFF549FC(Code_Near_Jump)
  FFF54AC3  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF54AC9  59539F            movu.b  9Fh[r5], r3
  FFF54ACC  6601              mov.l   #0, r1
  FFF54ACE  FB227C0F0000      mov.l   #byte_F7C, r2  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54AD4  FBF2E7F10000      mov.l   #byte_F1E7, r15  ; XREF OUT: 0x0000F1E7:byte_F1E7
  FFF54ADA  EF15              mov.l   r1, r5
  FFF54ADC  BCA6              movu.w  24h[r2], r6
  FFF54ADE  C3F1              mov.b   r1, [r15]
  FFF54AE0  6103              cmp     #0, r3
  FFF54AE2  1D                bne.s   loc_FFF54AE7  ; XREF OUT: 0xFFF54AE7:loc_FFF54AE7
  FFF54AE3  6611              mov.l   #1, r1
  FFF54AE5  2E0D              bra.b   loc_FFF54AF2  ; XREF OUT: 0xFFF54AF2:loc_FFF54AF2
loc_FFF54AE7:
  ; XREF IN: 0xFFF54AE2(Code_Near_Jump)
  FFF54AE7  6113              cmp     #1, r3
  FFF54AE9  13                beq.s   loc_FFF54AEC  ; XREF OUT: 0xFFF54AEC:loc_FFF54AEC
  FFF54AEA  6611              mov.l   #1, r1
loc_FFF54AEC:
  ; XREF IN: 0xFFF54AE9(Code_Near_Jump)
  FFF54AEC  6615              mov.l   #1, r5
  FFF54AEE  6101              cmp     #0, r1
  FFF54AF0  2026              beq.b   loc_FFF54B16  ; XREF OUT: 0xFFF54B16:loc_FFF54B16
loc_FFF54AF2:
  ; XREF IN: 0xFFF54AE5(Code_Near_Jump)
  FFF54AF2  7606F401          cmp     #1F4h, r6
  FFF54AF6  2420              bgtu.b  loc_FFF54B16  ; XREF OUT: 0xFFF54B16:loc_FFF54B16
  FFF54AF8  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54AFE  5875              movu.b  [r7], r5
  FFF54B00  6125              cmp     #2, r5
  FFF54B02  220F              bgeu.b  loc_FFF54B11  ; XREF OUT: 0xFFF54B11:loc_FFF54B11
  FFF54B04  754115            mov.l   #15h, r1
  FFF54B07  05C910FB          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF54B0B  6611              mov.l   #1, r1
  FFF54B0D  055703FD          bsr.a   sub_FFF24E64  ; XREF OUT: 0xFFF24E64:sub_FFF24E64
loc_FFF54B11:
  ; XREF IN: 0xFFF54B02(Code_Near_Jump)
  FFF54B11  F87402            mov.b   #2, [r7]
  FFF54B14  2E73              bra.b   loc_FFF54B87  ; XREF OUT: 0xFFF54B87:loc_FFF54B87
loc_FFF54B16:
  ; XREF IN: 0xFFF54AF0(Code_Near_Jump), 0xFFF54AF6(Code_Near_Jump)
  FFF54B16  6105              cmp     #0, r5
  FFF54B18  2038              beq.b   loc_FFF54B50  ; XREF OUT: 0xFFF54B50:loc_FFF54B50
  FFF54B1A  7606E803          cmp     #3E8h, r6
  FFF54B1E  2432              bgtu.b  loc_FFF54B50  ; XREF OUT: 0xFFF54B50:loc_FFF54B50
  FFF54B20  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54B26  5875              movu.b  [r7], r5
  FFF54B28  6105              cmp     #0, r5
  FFF54B2A  2118              bne.b   loc_FFF54B42  ; XREF OUT: 0xFFF54B42:loc_FFF54B42
  FFF54B2C  6101              cmp     #0, r1
  FFF54B2E  1D                bne.s   loc_FFF54B33  ; XREF OUT: 0xFFF54B33:loc_FFF54B33
  FFF54B2F  754115            mov.l   #15h, r1
  FFF54B32  0C                bra.s   loc_FFF54B36  ; XREF OUT: 0xFFF54B36:loc_FFF54B36
loc_FFF54B33:
  ; XREF IN: 0xFFF54B2E(Code_Near_Jump)
  FFF54B33  754116            mov.l   #16h, r1
loc_FFF54B36:
  ; XREF IN: 0xFFF54B32(Code_Near_Jump)
  FFF54B36  059A10FB          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF54B3A  6611              mov.l   #1, r1
  FFF54B3C  052803FD          bsr.a   sub_FFF24E64  ; XREF OUT: 0xFFF24E64:sub_FFF24E64
  FFF54B40  5875              movu.b  [r7], r5
loc_FFF54B42:
  ; XREF IN: 0xFFF54B2A(Code_Near_Jump)
  FFF54B42  6125              cmp     #2, r5
  FFF54B44  1F                bne.s   loc_FFF54B4B  ; XREF OUT: 0xFFF54B4B:loc_FFF54B4B
  FFF54B45  76065802          cmp     #258h, r6
  FFF54B49  253E              bleu.b  loc_FFF54B87  ; XREF OUT: 0xFFF54B87:loc_FFF54B87
loc_FFF54B4B:
  ; XREF IN: 0xFFF54B44(Code_Near_Jump)
  FFF54B4B  F87401            mov.b   #1, [r7]
  FFF54B4E  2E39              bra.b   loc_FFF54B87  ; XREF OUT: 0xFFF54B87:loc_FFF54B87
loc_FFF54B50:
  ; XREF IN: 0xFFF54B18(Code_Near_Jump), 0xFFF54B1E(Code_Near_Jump)
  FFF54B50  76064C04          cmp     #44Ch, r6
  FFF54B54  2412              bgtu.b  loc_FFF54B66  ; XREF OUT: 0xFFF54B66:loc_FFF54B66
  FFF54B56  6105              cmp     #0, r5
  FFF54B58  212B              bne.b   loc_FFF54B83  ; XREF OUT: 0xFFF54B83:loc_FFF54B83
  FFF54B5A  6101              cmp     #0, r1
  FFF54B5C  2027              beq.b   loc_FFF54B83  ; XREF OUT: 0xFFF54B83:loc_FFF54B83
  FFF54B5E  76065802          cmp     #258h, r6
  FFF54B62  2410              bgtu.b  loc_FFF54B72  ; XREF OUT: 0xFFF54B72:loc_FFF54B72
  FFF54B64  2E1F              bra.b   loc_FFF54B83  ; XREF OUT: 0xFFF54B83:loc_FFF54B83
loc_FFF54B66:
  ; XREF IN: 0xFFF54B54(Code_Near_Jump)
  FFF54B66  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54B6C  5875              movu.b  [r7], r5
  FFF54B6E  6105              cmp     #0, r5
  FFF54B70  2013              beq.b   loc_FFF54B83  ; XREF OUT: 0xFFF54B83:loc_FFF54B83
loc_FFF54B72:
  ; XREF IN: 0xFFF54B62(Code_Near_Jump)
  FFF54B72  FB72E6F10000      mov.l   #byte_F1E6, r7  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54B78  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF54B7E  F87400            mov.b   #0, [r7]
  FFF54B81  F054              bset    #4, [r5].b
loc_FFF54B83:
  ; XREF IN: 0xFFF54B58(Code_Near_Jump), 0xFFF54B5C(Code_Near_Jump), 0xFFF54B64(Code_Near_Jump), 0xFFF54B70(Code_Near_Jump)
  FFF54B83  051103FD          bsr.a   sub_FFF24E94  ; XREF OUT: 0xFFF24E94:sub_FFF24E94
loc_FFF54B87:
  ; XREF IN: 0xFFF549F2(Code_Near_Jump), 0xFFF54A38(Code_Near_Jump), 0xFFF54A62(Code_Near_Jump), 0xFFF54B14(Code_Near_Jump), 0xFFF54B49(Code_Near_Jump), 0xFFF54B4E(Code_Near_Jump)
  FFF54B87  FB42E8F10000      mov.l   #byte_F1E8, r4  ; XREF OUT: 0x0000F1E8:byte_F1E8
  FFF54B8D  F84400            mov.b   #0, [r4]
loc_FFF54B90:
  ; XREF IN: 0xFFF54A6F(Code_Near_Jump), 0xFFF54A7A(Code_Near_Jump), 0xFFF54A91(Code_Near_Jump), 0xFFF54A99(Code_Near_Jump), 0xFFF54AC0(Code_Near_Jump)
  FFF54B90  05CB02FD          bsr.a   sub_FFF24E5B  ; XREF OUT: 0xFFF24E5B:sub_FFF24E5B
  FFF54B94  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF54B9A  5845              movu.b  [r4], r5
  FFF54B9C  6105              cmp     #0, r5
  FFF54B9E  211A              bne.b   loc_FFF54BB8  ; XREF OUT: 0xFFF54BB8:loc_FFF54BB8
  FFF54BA0  6101              cmp     #0, r1
  FFF54BA2  202C              beq.b   loc_FFF54BCE  ; XREF OUT: 0xFFF54BCE:loc_FFF54BCE
  FFF54BA4  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF54BAA  F8440C            mov.b   #0Ch, [r4]
  FFF54BAD  6602              mov.l   #0, r2
  FFF54BAF  6651              mov.l   #5, r1
  FFF54BB1  052E03FD          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF54BB5  3F6703            rtsd    #0Ch, r6-r7
loc_FFF54BB8:
  ; XREF IN: 0xFFF54B9E(Code_Near_Jump)
  FFF54BB8  6155              cmp     #5, r5
  FFF54BBA  2114              bne.b   loc_FFF54BCE  ; XREF OUT: 0xFFF54BCE:loc_FFF54BCE
  FFF54BBC  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF54BC2  5845              movu.b  [r4], r5
  FFF54BC4  61C5              cmp     #0Ch, r5
  FFF54BC6  18                bne.s   loc_FFF54BCE  ; XREF OUT: 0xFFF54BCE:loc_FFF54BCE
  FFF54BC7  6101              cmp     #0, r1
  FFF54BC9  1D                bne.s   loc_FFF54BCE  ; XREF OUT: 0xFFF54BCE:loc_FFF54BCE
  FFF54BCA  056303FD          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF54BCE:
  ; XREF IN: 0xFFF54BA2(Code_Near_Jump), 0xFFF54BBA(Code_Near_Jump), 0xFFF54BC6(Code_Near_Jump), 0xFFF54BC9(Code_Near_Jump)
  FFF54BCE  3F6703            rtsd    #0Ch, r6-r7
