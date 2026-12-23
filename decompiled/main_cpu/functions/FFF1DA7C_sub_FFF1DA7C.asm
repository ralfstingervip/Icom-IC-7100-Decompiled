; ============================================================================
; Function: sub_FFF1DA7C
; Address:  0xFFF1DA7C - 0xFFF1DC87 (size=523 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1E2D0 (sub_FFF1E125) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1D88D (sub_FFF1D88D) [Code_Near_Call]
;   -> 0xFFF1D739 (sub_FFF1D739) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF1DA7C:
  ; XREF IN: 0xFFF1E2D0(Code_Near_Call)
  FFF1DA7C  6E6A              pushm   r6-r10
  FFF1DA7E  FBA2E4B10000      mov.l   #byte_B1E4, r10  ; XREF OUT: 0x0000B1E4:byte_B1E4
  FFF1DA84  EF18              mov.l   r1, r8
  FFF1DA86  59A101            movu.b  1[r10], r1
  FFF1DA89  6609              mov.l   #0, r9
  FFF1DA8B  3902FE            bsr.w   sub_FFF1D88D  ; XREF OUT: 0xFFF1D88D:sub_FFF1D88D
  FFF1DA8E  FB3245B5F9FF      mov.l   #unk_FFF9B545, r3  ; XREF OUT: 0xFFF9B545:unk_FFF9B545
  FFF1DA94  EF97              mov.l   r9, r7
  FFF1DA96  4B13              add     r1, r3
  FFF1DA98  EF94              mov.l   r9, r4
  FFF1DA9A  6101              cmp     #0, r1
  FFF1DA9C  10                beq.s   loc_FFF1DAA4  ; XREF OUT: 0xFFF1DAA4:loc_FFF1DAA4
  FFF1DA9D  7134FF            add     #-1, r3, r4
  FFF1DAA0  5844              movu.b  [r4], r4
  FFF1DAA2  6214              add     #1, r4
loc_FFF1DAA4:
  ; XREF IN: 0xFFF1DA9C(Code_Near_Jump)
  FFF1DAA4  58AF              movu.b  [r10], r15
  FFF1DAA6  5835              movu.b  [r3], r5
  FFF1DAA8  FF23F4            add     r15, r4, r3
  FFF1DAAB  4734              cmp     r3, r4
  FFF1DAAD  2A75              bgt.b   loc_FFF1DB22  ; XREF OUT: 0xFFF1DB22:loc_FFF1DB22
  FFF1DAAF  4753              cmp     r5, r3
  FFF1DAB1  2A71              bgt.b   loc_FFF1DB22  ; XREF OUT: 0xFFF1DB22:loc_FFF1DB22
  FFF1DAB3  FB224AC9F8FF      mov.l   #unk_FFF8C94A, r2  ; XREF OUT: 0xFFF8C94A:unk_FFF8C94A
  FFF1DAB9  FDC135            shll    #1, r3, r5
  FFF1DABC  4B52              add     r5, r2
  FFF1DABE  6103              cmp     #0, r3
  FFF1DAC0  1C                bne.s   loc_FFF1DAC4  ; XREF OUT: 0xFFF1DAC4:loc_FFF1DAC4
  FFF1DAC1  6603              mov.l   #0, r3
  FFF1DAC3  08                bra.s   loc_FFF1DACB  ; XREF OUT: 0xFFF1DACB:loc_FFF1DACB
loc_FFF1DAC4:
  ; XREF IN: 0xFFF1DAC0(Code_Near_Jump)
  FFF1DAC4  7124FE            add     #-2, r2, r4
  FFF1DAC7  5C43              movu.w  [r4], r3
  FFF1DAC9  6213              add     #1, r3
loc_FFF1DACB:
  ; XREF IN: 0xFFF1DAC3(Code_Near_Jump)
  FFF1DACB  5C26              movu.w  [r2], r6
  FFF1DACD  FB224BB5F9FF      mov.l   #unk_FFF9B54B, r2  ; XREF OUT: 0xFFF9B54B:unk_FFF9B54B
  FFF1DAD3  59A401            movu.b  1[r10], r4
  FFF1DAD6  FEC125            movu.b  [r1, r2], r5
  FFF1DAD9  FF0254            sub     r5, r4, r2
  FFF1DADC  4B32              add     r3, r2
  FFF1DADE  4723              cmp     r2, r3
  FFF1DAE0  2A42              bgt.b   loc_FFF1DB22  ; XREF OUT: 0xFFF1DB22:loc_FFF1DB22
  FFF1DAE2  4762              cmp     r6, r2
  FFF1DAE4  2A3E              bgt.b   loc_FFF1DB22  ; XREF OUT: 0xFFF1DB22:loc_FFF1DB22
  FFF1DAE6  5B86              movu.b  r8, r6
  FFF1DAE8  755630            cmp     #30h, r6 ; '0'
  FFF1DAEB  2017              beq.b   loc_FFF1DB02  ; XREF OUT: 0xFFF1DB02:loc_FFF1DB02
  FFF1DAED  755631            cmp     #31h, r6 ; '1'
  FFF1DAF0  2132              bne.b   loc_FFF1DB22  ; XREF OUT: 0xFFF1DB22:loc_FFF1DB22
  FFF1DAF2  FB4290C2F8FF      mov.l   #unk_FFF8C290, r4  ; XREF OUT: 0xFFF8C290:unk_FFF8C290
  FFF1DAF8  FDC223            shll    #2, r2, r3
  FFF1DAFB  FEC345            movu.b  [r3, r4], r5
  FFF1DAFE  6105              cmp     #0, r5
  FFF1DB00  2022              beq.b   loc_FFF1DB22  ; XREF OUT: 0xFFF1DB22:loc_FFF1DB22
loc_FFF1DB02:
  ; XREF IN: 0xFFF1DAEB(Code_Near_Jump)
  FFF1DB02  FDC223            shll    #2, r2, r3
  FFF1DB05  755631            cmp     #31h, r6 ; '1'
  FFF1DB08  19                bne.s   loc_FFF1DB11  ; XREF OUT: 0xFFF1DB11:loc_FFF1DB11
  FFF1DB09  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1DB0F  F056              bset    #6, [r5].b
loc_FFF1DB11:
  ; XREF IN: 0xFFF1DB08(Code_Near_Jump)
  FFF1DB11  FB428EC2F8FF      mov.l   #unk_FFF8C28E, r4  ; XREF OUT: 0xFFF8C28E:unk_FFF8C28E
  FFF1DB17  4B34              add     r3, r4
  FFF1DB19  B0C5              movu.b  2[r4], r5
  FFF1DB1B  6105              cmp     #0, r5
  FFF1DB1D  13                beq.s   loc_FFF1DB20  ; XREF OUT: 0xFFF1DB20:loc_FFF1DB20
  FFF1DB1E  6619              mov.l   #1, r9
loc_FFF1DB20:
  ; XREF IN: 0xFFF1DB1D(Code_Near_Jump)
  FFF1DB20  5C47              movu.w  [r4], r7
loc_FFF1DB22:
  ; XREF IN: 0xFFF1DAAD(Code_Near_Jump), 0xFFF1DAB1(Code_Near_Jump), 0xFFF1DAE0(Code_Near_Jump), 0xFFF1DAE4(Code_Near_Jump), 0xFFF1DAF0(Code_Near_Jump), 0xFFF1DB00(Code_Near_Jump)
  FFF1DB22  76070101          cmp     #101h, r7
  FFF1DB26  17                beq.s   loc_FFF1DB2D  ; XREF OUT: 0xFFF1DB2D:loc_FFF1DB2D
  FFF1DB27  76070F01          cmp     #10Fh, r7
  FFF1DB2B  210E              bne.b   loc_FFF1DB39  ; XREF OUT: 0xFFF1DB39:loc_FFF1DB39
loc_FFF1DB2D:
  ; XREF IN: 0xFFF1DB26(Code_Near_Jump)
  FFF1DB2D  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1DB33  C1A302            mov.b   2[r10], [r3]
  FFF1DB36  383401            bra.w   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
loc_FFF1DB39:
  ; XREF IN: 0xFFF1DB2B(Code_Near_Jump)
  FFF1DB39  755750            cmp     #50h, r7 ; 'P'
  FFF1DB3C  2171              bne.b   loc_FFF1DBAD  ; XREF OUT: 0xFFF1DBAD:loc_FFF1DBAD
  FFF1DB3E  FB424BB5F9FF      mov.l   #unk_FFF9B54B, r4  ; XREF OUT: 0xFFF9B54B:unk_FFF9B54B
  FFF1DB44  FEC145            movu.b  [r1, r4], r5
  FFF1DB47  59A401            movu.b  1[r10], r4
  FFF1DB4A  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1DB50  4354              sub     r5, r4
  FFF1DB52  C334              mov.b   r4, [r3]
  FFF1DB54  39E5FB            bsr.w   sub_FFF1D739  ; XREF OUT: 0xFFF1D739:sub_FFF1D739
  FFF1DB57  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1DB5D  5834              movu.b  [r3], r4
  FFF1DB5F  751114            mul     #14h, r1
  FFF1DB62  6C24              shll    #2, r4
  FFF1DB64  FB62EAAFF8FF      mov.l   #unk_FFF8AFEA, r6  ; XREF OUT: 0xFFF8AFEA:unk_FFF8AFEA
  FFF1DB6A  4B41              add     r4, r1
  FFF1DB6C  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1DB72  4B16              add     r1, r6
  FFF1DB74  F456              btst    #6, [r5].b
  FFF1DB76  FCDB52            scgeu.l r5
  FFF1DB79  6609              mov.l   #0, r9
  FFF1DB7B  B0E4              movu.b  2[r6], r4
  FFF1DB7D  6105              cmp     #0, r5
  FFF1DB7F  12                beq.s   loc_FFF1DB89  ; XREF OUT: 0xFFF1DB89:loc_FFF1DB89
  FFF1DB80  6104              cmp     #0, r4
  FFF1DB82  14                beq.s   loc_FFF1DB86  ; XREF OUT: 0xFFF1DB86:loc_FFF1DB86
  FFF1DB83  6105              cmp     #0, r5
  FFF1DB85  1C                bne.s   loc_FFF1DB89  ; XREF OUT: 0xFFF1DB89:loc_FFF1DB89
loc_FFF1DB86:
  ; XREF IN: 0xFFF1DB82(Code_Near_Jump)
  FFF1DB86  6607              mov.l   #0, r7
  FFF1DB88  08                bra.s   loc_FFF1DB90  ; XREF OUT: 0xFFF1DB90:loc_FFF1DB90
loc_FFF1DB89:
  ; XREF IN: 0xFFF1DB7F(Code_Near_Jump), 0xFFF1DB85(Code_Near_Jump)
  FFF1DB89  5C67              movu.w  [r6], r7
  FFF1DB8B  6104              cmp     #0, r4
  FFF1DB8D  13                beq.s   loc_FFF1DB90  ; XREF OUT: 0xFFF1DB90:loc_FFF1DB90
  FFF1DB8E  6619              mov.l   #1, r9
loc_FFF1DB90:
  ; XREF IN: 0xFFF1DB88(Code_Near_Jump), 0xFFF1DB8D(Code_Near_Jump)
  FFF1DB90  05A541FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1DB94  6101              cmp     #0, r1
  FFF1DB96  3AD400            beq.w   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
  FFF1DB99  6107              cmp     #0, r7
  FFF1DB9B  3ACF00            beq.w   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
  FFF1DB9E  399D34            bsr.w   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF1DBA1  6101              cmp     #0, r1
  FFF1DBA3  3BC700            bne.w   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
  FFF1DBA6  05953EFF          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF1DBAA  38C000            bra.w   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
loc_FFF1DBAD:
  ; XREF IN: 0xFFF1DB3C(Code_Near_Jump)
  FFF1DBAD  7557C0            cmp     #-40h, r7
  FFF1DBB0  12                beq.s   loc_FFF1DBBA  ; XREF OUT: 0xFFF1DBBA:loc_FFF1DBBA
  FFF1DBB1  7557C1            cmp     #-3Fh, r7
  FFF1DBB4  16                beq.s   loc_FFF1DBBA  ; XREF OUT: 0xFFF1DBBA:loc_FFF1DBBA
  FFF1DBB5  7557C2            cmp     #-3Eh, r7
  FFF1DBB8  213A              bne.b   loc_FFF1DBF2  ; XREF OUT: 0xFFF1DBF2:loc_FFF1DBF2
loc_FFF1DBBA:
  ; XREF IN: 0xFFF1DBB0(Code_Near_Jump), 0xFFF1DBB4(Code_Near_Jump)
  FFF1DBBA  FB424BB5F9FF      mov.l   #unk_FFF9B54B, r4  ; XREF OUT: 0xFFF9B54B:unk_FFF9B54B
  FFF1DBC0  FEC145            movu.b  [r1, r4], r5
  FFF1DBC3  59A201            movu.b  1[r10], r2
  FFF1DBC6  4352              sub     r5, r2
  FFF1DBC8  61BF              cmp     #0Bh, r15
  FFF1DBCA  11                beq.s   loc_FFF1DBD3  ; XREF OUT: 0xFFF1DBD3:loc_FFF1DBD3
  FFF1DBCB  755F11            cmp     #11h, r15
  FFF1DBCE  15                beq.s   loc_FFF1DBD3  ; XREF OUT: 0xFFF1DBD3:loc_FFF1DBD3
  FFF1DBCF  61CF              cmp     #0Ch, r15
  FFF1DBD1  15                beq.s   loc_FFF1DBD6  ; XREF OUT: 0xFFF1DBD6:loc_FFF1DBD6
  FFF1DBD2  0F                bra.s   loc_FFF1DBD9  ; XREF OUT: 0xFFF1DBD9:loc_FFF1DBD9
loc_FFF1DBD3:
  ; XREF IN: 0xFFF1DBCA(Code_Near_Jump), 0xFFF1DBCE(Code_Near_Jump)
  FFF1DBD3  6624              mov.l   #2, r4
  FFF1DBD5  0E                bra.s   loc_FFF1DBDB  ; XREF OUT: 0xFFF1DBDB:loc_FFF1DBDB
loc_FFF1DBD6:
  ; XREF IN: 0xFFF1DBD1(Code_Near_Jump)
  FFF1DBD6  6634              mov.l   #3, r4
  FFF1DBD8  0B                bra.s   loc_FFF1DBDB  ; XREF OUT: 0xFFF1DBDB:loc_FFF1DBDB
loc_FFF1DBD9:
  ; XREF IN: 0xFFF1DBD2(Code_Near_Jump)
  FFF1DBD9  6614              mov.l   #1, r4
loc_FFF1DBDB:
  ; XREF IN: 0xFFF1DBD5(Code_Near_Jump), 0xFFF1DBD8(Code_Near_Jump)
  FFF1DBDB  5B22              movu.b  r2, r2
  FFF1DBDD  EF25              mov.l   r2, r5
  FFF1DBDF  FC2745            divu    r4, r5
  FFF1DBE2  EF43              mov.l   r4, r3
  FFF1DBE4  4F35              mul     r3, r5
  FFF1DBE6  4352              sub     r5, r2
  FFF1DBE8  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1DBEE  C332              mov.b   r2, [r3]
  FFF1DBF0  2E7A              bra.b   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
loc_FFF1DBF2:
  ; XREF IN: 0xFFF1DBB8(Code_Near_Jump)
  FFF1DBF2  76070001          cmp     #100h, r7
  FFF1DBF6  2043              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DBF8  76070801          cmp     #108h, r7
  FFF1DBFC  203D              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DBFE  76070C01          cmp     #10Ch, r7
  FFF1DC02  2037              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC04  76070E01          cmp     #10Eh, r7
  FFF1DC08  2031              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC0A  75574D            cmp     #4Dh, r7 ; 'M'
  FFF1DC0D  202C              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC0F  75574F            cmp     #4Fh, r7 ; 'O'
  FFF1DC12  2027              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC14  7557F0            cmp     #-10h, r7
  FFF1DC17  2022              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC19  755751            cmp     #51h, r7 ; 'Q'
  FFF1DC1C  201D              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC1E  7557B8            cmp     #-48h, r7
  FFF1DC21  2018              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC23  7557BF            cmp     #-41h, r7
  FFF1DC26  2013              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC28  7557C6            cmp     #-3Ah, r7
  FFF1DC2B  200E              beq.b   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC2D  76071B01          cmp     #11Bh, r7
  FFF1DC31  10                beq.s   loc_FFF1DC39  ; XREF OUT: 0xFFF1DC39:loc_FFF1DC39
  FFF1DC32  7557BA            cmp     #-46h, r7
  FFF1DC35  201C              beq.b   loc_FFF1DC51  ; XREF OUT: 0xFFF1DC51:loc_FFF1DC51
  FFF1DC37  2E33              bra.b   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
loc_FFF1DC39:
  ; XREF IN: 0xFFF1DBF6(Code_Near_Jump), 0xFFF1DBFC(Code_Near_Jump), 0xFFF1DC02(Code_Near_Jump), 0xFFF1DC08(Code_Near_Jump), 0xFFF1DC0D(Code_Near_Jump), 0xFFF1DC12(Code_Near_Jump), 0xFFF1DC17(Code_Near_Jump), 0xFFF1DC1C(Code_Near_Jump), ... (+4)
  FFF1DC39  FB424BB5F9FF      mov.l   #unk_FFF9B54B, r4  ; XREF OUT: 0xFFF9B54B:unk_FFF9B54B
  FFF1DC3F  FEC145            movu.b  [r1, r4], r5
  FFF1DC42  59A401            movu.b  1[r10], r4
  FFF1DC45  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1DC4B  4354              sub     r5, r4
  FFF1DC4D  C334              mov.b   r4, [r3]
  FFF1DC4F  2E1B              bra.b   loc_FFF1DC6A  ; XREF OUT: 0xFFF1DC6A:loc_FFF1DC6A
loc_FFF1DC51:
  ; XREF IN: 0xFFF1DC35(Code_Near_Jump)
  FFF1DC51  FB524BB5F9FF      mov.l   #unk_FFF9B54B, r5  ; XREF OUT: 0xFFF9B54B:unk_FFF9B54B
  FFF1DC57  FEC154            movu.b  [r1, r5], r4
  FFF1DC5A  59A301            movu.b  1[r10], r3
  FFF1DC5D  FF0543            sub     r4, r3, r5
  FFF1DC60  6085              sub     #8, r5
  FFF1DC62  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1DC68  C335              mov.b   r5, [r3]
loc_FFF1DC6A:
  ; XREF IN: 0xFFF1DB36(Code_Near_Jump), 0xFFF1DB96(Code_Near_Jump), 0xFFF1DB9B(Code_Near_Jump), 0xFFF1DBA3(Code_Near_Jump), 0xFFF1DBAA(Code_Near_Jump), 0xFFF1DBF0(Code_Near_Jump), 0xFFF1DC37(Code_Near_Jump), 0xFFF1DC4F(Code_Near_Jump)
  FFF1DC6A  6109              cmp     #0, r9
  FFF1DC6C  2016              beq.b   loc_FFF1DC82  ; XREF OUT: 0xFFF1DC82:loc_FFF1DC82
  FFF1DC6E  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1DC74  F456              btst    #6, [r5].b
  FFF1DC76  FCF052            bmgeu   #4, [r5].b
  FFF1DC79  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1DC7F  3C5C00            mov.b   #0, 0Ch[r5]
loc_FFF1DC82:
  ; XREF IN: 0xFFF1DC6C(Code_Near_Jump)
  FFF1DC82  5F71              movu.w  r7, r1
  FFF1DC84  3F6A05            rtsd    #14h, r6-r10
