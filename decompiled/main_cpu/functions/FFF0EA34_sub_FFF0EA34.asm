; ============================================================================
; Function: sub_FFF0EA34
; Address:  0xFFF0EA34 - 0xFFF0EB84 (size=336 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EBBD (sub_FFF0EB84) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF0EF02 (sub_FFF0EF02) [Code_Near_Call]
;   -> 0xFFF12613 (sub_FFF12613) [Code_Near_Call]
;   -> 0xFFF1262B (sub_FFF1262B) [Code_Near_Call]
;   -> 0xFFF0EF8E (sub_FFF0EF8E) [Code_Near_Call]
;   -> 0xFFF0E754 (sub_FFF0E754) [Code_Near_Call]
;   -> 0xFFF0F173 (sub_FFF0F173) [Code_Near_Call]
;   -> 0xFFF0EFF6 (sub_FFF0EFF6) [Code_Near_Call]
;   -> 0xFFF0E75E (sub_FFF0E75E) [Code_Near_Call]
; ============================================================================

sub_FFF0EA34:
  ; XREF IN: 0xFFF0EBBD(Code_Near_Call)
  FFF0EA34  6E69              pushm   r6-r9
  FFF0EA36  FB52078D0000      mov.l   #byte_8D07, r5  ; XREF OUT: 0x00008D07:byte_8D07
  FFF0EA3C  5858              movu.b  [r5], r8
  FFF0EA3E  39C404            bsr.w   sub_FFF0EF02  ; XREF OUT: 0xFFF0EF02:sub_FFF0EF02
  FFF0EA41  6607              mov.l   #0, r7
  FFF0EA43  755112            cmp     #12h, r1
  FFF0EA46  2141              bne.b   loc_FFF0EA87  ; XREF OUT: 0xFFF0EA87:loc_FFF0EA87
  FFF0EA48  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF0EA4E  59454D            movu.b  4Dh[r4], r5
  FFF0EA51  6105              cmp     #0, r5
  FFF0EA53  2134              bne.b   loc_FFF0EA87  ; XREF OUT: 0xFFF0EA87:loc_FFF0EA87
  FFF0EA55  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF0EA5B  F456              btst    #6, [r5].b
  FFF0EA5D  202A              beq.b   loc_FFF0EA87  ; XREF OUT: 0xFFF0EA87:loc_FFF0EA87
  FFF0EA5F  05B43B00          bsr.a   sub_FFF12613  ; XREF OUT: 0xFFF12613:sub_FFF12613
  FFF0EA63  6101              cmp     #0, r1
  FFF0EA65  2022              beq.b   loc_FFF0EA87  ; XREF OUT: 0xFFF0EA87:loc_FFF0EA87
  FFF0EA67  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF0EA6D  5845              movu.b  [r4], r5
  FFF0EA6F  6105              cmp     #0, r5
  FFF0EA71  2116              bne.b   loc_FFF0EA87  ; XREF OUT: 0xFFF0EA87:loc_FFF0EA87
  FFF0EA73  FB92F88C0000      mov.l   #byte_8CF8, r9  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EA79  599501            movu.b  1[r9], r5
  FFF0EA7C  6105              cmp     #0, r5
  FFF0EA7E  19                bne.s   loc_FFF0EA87  ; XREF OUT: 0xFFF0EA87:loc_FFF0EA87
  FFF0EA7F  6616              mov.l   #1, r6
  FFF0EA81  FD74C803          tst     #3, r8
  FFF0EA85  211D              bne.b   loc_FFF0EAA2  ; XREF OUT: 0xFFF0EAA2:loc_FFF0EAA2
loc_FFF0EA87:
  ; XREF IN: 0xFFF0EA46(Code_Near_Jump), 0xFFF0EA53(Code_Near_Jump), 0xFFF0EA5D(Code_Near_Jump), 0xFFF0EA65(Code_Near_Jump), 0xFFF0EA71(Code_Near_Jump), 0xFFF0EA7E(Code_Near_Jump)
  FFF0EA87  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF0EA8D  6606              mov.l   #0, r6
  FFF0EA8F  F55001            btst    #0, 1[r5].b
  FFF0EA92  2010              beq.b   loc_FFF0EAA2  ; XREF OUT: 0xFFF0EAA2:loc_FFF0EAA2
  FFF0EA94  05973B00          bsr.a   sub_FFF1262B  ; XREF OUT: 0xFFF1262B:sub_FFF1262B
  FFF0EA98  6101              cmp     #0, r1
  FFF0EA9A  10                beq.s   loc_FFF0EAA2  ; XREF OUT: 0xFFF0EAA2:loc_FFF0EAA2
  FFF0EA9B  FD74C805          tst     #5, r8
  FFF0EA9F  13                beq.s   loc_FFF0EAA2  ; XREF OUT: 0xFFF0EAA2:loc_FFF0EAA2
  FFF0EAA0  6617              mov.l   #1, r7
loc_FFF0EAA2:
  ; XREF IN: 0xFFF0EA85(Code_Near_Jump), 0xFFF0EA92(Code_Near_Jump), 0xFFF0EA9A(Code_Near_Jump), 0xFFF0EA9F(Code_Near_Jump)
  FFF0EAA2  FB92F88C0000      mov.l   #byte_8CF8, r9  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EAA8  4496              cmp     [r9], r6
  FFF0EAAA  202F              beq.b   loc_FFF0EAD9  ; XREF OUT: 0xFFF0EAD9:loc_FFF0EAD9
  FFF0EAAC  C396              mov.b   r6, [r9]
  FFF0EAAE  6106              cmp     #0, r6
  FFF0EAB0  2026              beq.b   loc_FFF0EAD6  ; XREF OUT: 0xFFF0EAD6:loc_FFF0EAD6
  FFF0EAB2  FB2241F1F0FF      mov.l   #sub_FFF0F141, r2  ; XREF OUT: 0xFFF0F141:sub_FFF0F141
  FFF0EAB8  6621              mov.l   #2, r1
  FFF0EABA  39D404            bsr.w   sub_FFF0EF8E  ; XREF OUT: 0xFFF0EF8E:sub_FFF0EF8E
  FFF0EABD  3997FC            bsr.w   sub_FFF0E754  ; XREF OUT: 0xFFF0E754:sub_FFF0E754
  FFF0EAC0  39B306            bsr.w   sub_FFF0F173  ; XREF OUT: 0xFFF0F173:sub_FFF0F173
  FFF0EAC3  6605              mov.l   #0, r5
  FFF0EAC5  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF0EACB  C345              mov.b   r5, [r4]
  FFF0EACD  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF0EAD3  C345              mov.b   r5, [r4]
  FFF0EAD5  0C                bra.s   loc_FFF0EAD9  ; XREF OUT: 0xFFF0EAD9:loc_FFF0EAD9
loc_FFF0EAD6:
  ; XREF IN: 0xFFF0EAB0(Code_Near_Jump)
  FFF0EAD6  392005            bsr.w   sub_FFF0EFF6  ; XREF OUT: 0xFFF0EFF6:sub_FFF0EFF6
loc_FFF0EAD9:
  ; XREF IN: 0xFFF0EAAA(Code_Near_Jump), 0xFFF0EAD5(Code_Near_Jump)
  FFF0EAD9  459701            cmp     1[r9], r7
  FFF0EADC  2028              beq.b   loc_FFF0EB04  ; XREF OUT: 0xFFF0EB04:loc_FFF0EB04
  FFF0EADE  C79701            mov.b   r7, 1[r9]
  FFF0EAE1  6107              cmp     #0, r7
  FFF0EAE3  201E              beq.b   loc_FFF0EB01  ; XREF OUT: 0xFFF0EB01:loc_FFF0EB01
  FFF0EAE5  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF0EAEB  F05E              bclr    #6, [r5].b
  FFF0EAED  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0EAF3  F056              bset    #6, [r5].b
  FFF0EAF5  FB225CF1F0FF      mov.l   #sub_FFF0F15C, r2  ; XREF OUT: 0xFFF0F15C:sub_FFF0F15C
  FFF0EAFB  6641              mov.l   #4, r1
  FFF0EAFD  399104            bsr.w   sub_FFF0EF8E  ; XREF OUT: 0xFFF0EF8E:sub_FFF0EF8E
  FFF0EB00  0C                bra.s   loc_FFF0EB04  ; XREF OUT: 0xFFF0EB04:loc_FFF0EB04
loc_FFF0EB01:
  ; XREF IN: 0xFFF0EAE3(Code_Near_Jump)
  FFF0EB01  39F504            bsr.w   sub_FFF0EFF6  ; XREF OUT: 0xFFF0EFF6:sub_FFF0EFF6
loc_FFF0EB04:
  ; XREF IN: 0xFFF0EADC(Code_Near_Jump), 0xFFF0EB00(Code_Near_Jump)
  FFF0EB04  5895              movu.b  [r9], r5
  FFF0EB06  6105              cmp     #0, r5
  FFF0EB08  2079              beq.b   loc_FFF0EB81  ; XREF OUT: 0xFFF0EB81:loc_FFF0EB81
  FFF0EB0A  3954FC            bsr.w   sub_FFF0E75E  ; XREF OUT: 0xFFF0E75E:sub_FFF0E75E
  FFF0EB0D  FB52F88C0000      mov.l   #byte_8CF8, r5  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EB13  F55707            btst    #7, 7[r5].b
  FFF0EB16  206B              beq.b   loc_FFF0EB81  ; XREF OUT: 0xFFF0EB81:loc_FFF0EB81
  FFF0EB18  F15F07            bclr    #7, 7[r5].b
  FFF0EB1B  F55607            btst    #6, 7[r5].b
  FFF0EB1E  2141              bne.b   loc_FFF0EB5F  ; XREF OUT: 0xFFF0EB5F:loc_FFF0EB5F
  FFF0EB20  599306            movu.b  6[r9], r3
  FFF0EB23  75531F            cmp     #1Fh, r3
  FFF0EB26  17                beq.s   loc_FFF0EB2D  ; XREF OUT: 0xFFF0EB2D:loc_FFF0EB2D
  FFF0EB27  75531B            cmp     #1Bh, r3
  FFF0EB2A  11                beq.s   loc_FFF0EB33  ; XREF OUT: 0xFFF0EB33:loc_FFF0EB33
  FFF0EB2B  2E0E              bra.b   loc_FFF0EB39  ; XREF OUT: 0xFFF0EB39:loc_FFF0EB39
loc_FFF0EB2D:
  ; XREF IN: 0xFFF0EB26(Code_Near_Jump)
  FFF0EB2D  F9940800          mov.b   #0, 8[r9]
  FFF0EB31  2E2E              bra.b   loc_FFF0EB5F  ; XREF OUT: 0xFFF0EB5F:loc_FFF0EB5F
loc_FFF0EB33:
  ; XREF IN: 0xFFF0EB2A(Code_Near_Jump)
  FFF0EB33  F9940801          mov.b   #1, 8[r9]
  FFF0EB37  2E28              bra.b   loc_FFF0EB5F  ; XREF OUT: 0xFFF0EB5F:loc_FFF0EB5F
loc_FFF0EB39:
  ; XREF IN: 0xFFF0EB2B(Code_Near_Jump)
  FFF0EB39  FDC135            shll    #1, r3, r5
  FFF0EB3C  499508            add     8[r9], r5
  FFF0EB3F  FB42D683F9FF      mov.l   #unk_FFF983D6, r4  ; XREF OUT: 0xFFF983D6:unk_FFF983D6
  FFF0EB45  FEC542            movu.b  [r5, r4], r2
  FFF0EB48  755220            cmp     #20h, r2 ; ' '
  FFF0EB4B  2116              bne.b   loc_FFF0EB61  ; XREF OUT: 0xFFF0EB61:loc_FFF0EB61
  FFF0EB4D  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0EB53  5A345101          movu.b  151h[r3], r4
  FFF0EB57  6104              cmp     #0, r4
  FFF0EB59  10                beq.s   loc_FFF0EB61  ; XREF OUT: 0xFFF0EB61:loc_FFF0EB61
  FFF0EB5A  F9940800          mov.b   #0, 8[r9]
  FFF0EB5E  0B                bra.s   loc_FFF0EB61  ; XREF OUT: 0xFFF0EB61:loc_FFF0EB61
loc_FFF0EB5F:
  ; XREF IN: 0xFFF0EB1E(Code_Near_Jump), 0xFFF0EB31(Code_Near_Jump), 0xFFF0EB37(Code_Near_Jump)
  FFF0EB5F  6602              mov.l   #0, r2
loc_FFF0EB61:
  ; XREF IN: 0xFFF0EB4B(Code_Near_Jump), 0xFFF0EB59(Code_Near_Jump), 0xFFF0EB5E(Code_Near_Jump)
  FFF0EB61  6102              cmp     #0, r2
  FFF0EB63  201E              beq.b   loc_FFF0EB81  ; XREF OUT: 0xFFF0EB81:loc_FFF0EB81
  FFF0EB65  FB32E68C0000      mov.l   #byte_8CE6, r3  ; XREF OUT: 0x00008CE6:byte_8CE6
  FFF0EB6B  B434              movu.b  10h[r3], r4
  FFF0EB6D  755410            cmp     #10h, r4
  FFF0EB70  2504              bleu.b  loc_FFF0EB74  ; XREF OUT: 0xFFF0EB74:loc_FFF0EB74
  FFF0EB72  6604              mov.l   #0, r4
loc_FFF0EB74:
  ; XREF IN: 0xFFF0EB70(Code_Near_Jump)
  FFF0EB74  714501            add     #1, r4, r5
  FFF0EB77  64F5              and     #0Fh, r5
  FFF0EB79  FE0432            mov.b   r2, [r4, r3]
  FFF0EB7C  8435              mov.b   r5, 10h[r3]
  FFF0EB7E  3F6904            rtsd    #10h, r6-r9
loc_FFF0EB81:
  ; XREF IN: 0xFFF0EB08(Code_Near_Jump), 0xFFF0EB16(Code_Near_Jump), 0xFFF0EB63(Code_Near_Jump)
  FFF0EB81  3F6904            rtsd    #10h, r6-r9
