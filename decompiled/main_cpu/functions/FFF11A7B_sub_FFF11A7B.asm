; ============================================================================
; Function: sub_FFF11A7B
; Address:  0xFFF11A7B - 0xFFF11B43 (size=200 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4453A (sub_FFF444B6) [Code_Near_Call]
;   <- 0xFFF46605 (sub_FFF4655C) [Code_Near_Call]
;   <- 0xFFF4E37D (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF4E996 (sub_FFF4E93D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF57AF7 (sub_FFF57AF7) [Code_Near_Call]
;   -> 0xFFF11C20 (sub_FFF11C20) [Code_Near_Call]
;   -> 0xFFF11BCD (sub_FFF11BCD) [Code_Near_Call]
;   -> 0xFFF11B43 (sub_FFF11B43) [Code_Near_Call]
;   -> 0xFFF11C5D (sub_FFF11C5D) [Code_Near_Call]
; ============================================================================

sub_FFF11A7B:
  ; XREF IN: 0xFFF4453A(Code_Near_Call), 0xFFF46605(Code_Near_Call), 0xFFF4E37D(Code_Near_Call), 0xFFF4E996(Code_Near_Call)
  FFF11A7B  7EA6              push.l  r6
  FFF11A7D  5B16              movu.b  r1, r6
  FFF11A7F  6136              cmp     #3, r6
  FFF11A81  2011              beq.b   loc_FFF11A92  ; XREF OUT: 0xFFF11A92:loc_FFF11A92
  FFF11A83  6146              cmp     #4, r6
  FFF11A85  203E              beq.b   loc_FFF11AC3  ; XREF OUT: 0xFFF11AC3:loc_FFF11AC3
  FFF11A87  6156              cmp     #5, r6
  FFF11A89  2051              beq.b   loc_FFF11ADA  ; XREF OUT: 0xFFF11ADA:loc_FFF11ADA
  FFF11A8B  6126              cmp     #2, r6
  FFF11A8D  2077              beq.b   loc_FFF11B04  ; XREF OUT: 0xFFF11B04:loc_FFF11B04
  FFF11A8F  389D00            bra.w   loc_FFF11B2C  ; XREF OUT: 0xFFF11B2C:loc_FFF11B2C
loc_FFF11A92:
  ; XREF IN: 0xFFF11A81(Code_Near_Jump)
  FFF11A92  FB422CC30000      mov.l   #byte_C32C, r4  ; XREF OUT: 0x0000C32C:byte_C32C
  FFF11A98  B04D              movu.b  1[r4], r5
  FFF11A9A  6105              cmp     #0, r5
  FFF11A9C  201D              beq.b   loc_FFF11AB9  ; XREF OUT: 0xFFF11AB9:loc_FFF11AB9
  FFF11A9E  FB1256EA0000      mov.l   #byte_EA56, r1  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF11AA4  05536004          bsr.a   sub_FFF57AF7  ; XREF OUT: 0xFFF57AF7:sub_FFF57AF7
  FFF11AA8  6101              cmp     #0, r1
  FFF11AAA  210F              bne.b   loc_FFF11AB9  ; XREF OUT: 0xFFF11AB9:loc_FFF11AB9
  FFF11AAC  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11AB2  F055              bset    #5, [r5].b
  FFF11AB4  396C01            bsr.w   sub_FFF11C20  ; XREF OUT: 0xFFF11C20:sub_FFF11C20
  FFF11AB7  2E75              bra.b   loc_FFF11B2C  ; XREF OUT: 0xFFF11B2C:loc_FFF11B2C
loc_FFF11AB9:
  ; XREF IN: 0xFFF11A9C(Code_Near_Jump), 0xFFF11AAA(Code_Near_Jump)
  FFF11AB9  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11ABF  F05D              bclr    #5, [r5].b
  FFF11AC1  2E69              bra.b   loc_FFF11B2A  ; XREF OUT: 0xFFF11B2A:loc_FFF11B2A
loc_FFF11AC3:
  ; XREF IN: 0xFFF11A85(Code_Near_Jump)
  FFF11AC3  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11AC9  3C4801            mov.b   #1, 8[r4]
  FFF11ACC  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF11AD2  3D5100            mov.w   #0, 2[r5]
  FFF11AD5  39F800            bsr.w   sub_FFF11BCD  ; XREF OUT: 0xFFF11BCD:sub_FFF11BCD
  FFF11AD8  2E54              bra.b   loc_FFF11B2C  ; XREF OUT: 0xFFF11B2C:loc_FFF11B2C
loc_FFF11ADA:
  ; XREF IN: 0xFFF11A89(Code_Near_Jump)
  FFF11ADA  FB422CC30000      mov.l   #byte_C32C, r4  ; XREF OUT: 0x0000C32C:byte_C32C
  FFF11AE0  5845              movu.b  [r4], r5
  FFF11AE2  6105              cmp     #0, r5
  FFF11AE4  2016              beq.b   loc_FFF11AFA  ; XREF OUT: 0xFFF11AFA:loc_FFF11AFA
  FFF11AE6  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11AEC  F054              bset    #4, [r5].b
  FFF11AEE  F05F              bclr    #7, [r5].b
  FFF11AF0  3C5800            mov.b   #0, 8[r5]
  FFF11AF3  EF21              mov.l   r2, r1
  FFF11AF5  394E00            bsr.w   sub_FFF11B43  ; XREF OUT: 0xFFF11B43:sub_FFF11B43
  FFF11AF8  2E34              bra.b   loc_FFF11B2C  ; XREF OUT: 0xFFF11B2C:loc_FFF11B2C
loc_FFF11AFA:
  ; XREF IN: 0xFFF11AE4(Code_Near_Jump)
  FFF11AFA  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11B00  F05C              bclr    #4, [r5].b
  FFF11B02  2E28              bra.b   loc_FFF11B2A  ; XREF OUT: 0xFFF11B2A:loc_FFF11B2A
loc_FFF11B04:
  ; XREF IN: 0xFFF11A8D(Code_Near_Jump)
  FFF11B04  FB422CC30000      mov.l   #byte_C32C, r4  ; XREF OUT: 0x0000C32C:byte_C32C
  FFF11B0A  B0CD              movu.b  3[r4], r5
  FFF11B0C  6105              cmp     #0, r5
  FFF11B0E  2014              beq.b   loc_FFF11B22  ; XREF OUT: 0xFFF11B22:loc_FFF11B22
  FFF11B10  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11B16  F056              bset    #6, [r5].b
  FFF11B18  F05F              bclr    #7, [r5].b
  FFF11B1A  3C5800            mov.b   #0, 8[r5]
  FFF11B1D  394001            bsr.w   sub_FFF11C5D  ; XREF OUT: 0xFFF11C5D:sub_FFF11C5D
  FFF11B20  2E0C              bra.b   loc_FFF11B2C  ; XREF OUT: 0xFFF11B2C:loc_FFF11B2C
loc_FFF11B22:
  ; XREF IN: 0xFFF11B0E(Code_Near_Jump)
  FFF11B22  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11B28  F05E              bclr    #6, [r5].b
loc_FFF11B2A:
  ; XREF IN: 0xFFF11AC1(Code_Near_Jump), 0xFFF11B02(Code_Near_Jump)
  FFF11B2A  6606              mov.l   #0, r6
loc_FFF11B2C:
  ; XREF IN: 0xFFF11A8F(Code_Near_Jump), 0xFFF11AB7(Code_Near_Jump), 0xFFF11AD8(Code_Near_Jump), 0xFFF11AF8(Code_Near_Jump), 0xFFF11B20(Code_Near_Jump)
  FFF11B2C  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11B32  454602            cmp     2[r4], r6
  FFF11B35  290B              blt.b   loc_FFF11B40  ; XREF OUT: 0xFFF11B40:loc_FFF11B40
  FFF11B37  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11B3D  F15706            bset    #7, 6[r5].b
loc_FFF11B40:
  ; XREF IN: 0xFFF11B35(Code_Near_Jump)
  FFF11B40  3F6601            rtsd    #4, r6-r6
