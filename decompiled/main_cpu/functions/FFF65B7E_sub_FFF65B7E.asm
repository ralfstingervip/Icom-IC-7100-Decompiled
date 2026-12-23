; ============================================================================
; Function: sub_FFF65B7E
; Address:  0xFFF65B7E - 0xFFF65D26 (size=424 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF65DC5 (sub_FFF65D26) [Code_Near_Call]
;   <- 0xFFF65EF6 (sub_FFF65EB8) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF57AA5 (sub_FFF57AA5) [Code_Near_Call]
;   -> 0xFFF57A78 (sub_FFF57A78) [Code_Near_Call]
;   -> 0xFFF57A8A (sub_FFF57A8A) [Code_Near_Call]
;   -> 0xFFF57A31 (sub_FFF57A31) [Code_Near_Call]
;   -> 0xFFF57A9C (sub_FFF57A9C) [Code_Near_Call]
;   -> 0xFFF57ACD (sub_FFF57ACD) [Code_Near_Call]
;   -> 0xFFF45FCC (sub_FFF45FCC) [Code_Near_Call]
;   -> 0xFFF59E54 (sub_FFF59E54) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF65B7E:
  ; XREF IN: 0xFFF65DC5(Code_Near_Call), 0xFFF65EF6(Code_Near_Call)
  FFF65B7E  6E67              pushm   r6-r7
  FFF65B80  7100E0            add     #-20h, sp, sp
  FFF65B83  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF65B89  B145              movu.b  4[r4], r5
  FFF65B8B  EF27              mov.l   r2, r7
  FFF65B8D  64F5              and     #0Fh, r5
  FFF65B8F  EF16              mov.l   r1, r6
  FFF65B91  6185              cmp     #8, r5
  FFF65B93  3B7301            bne.w   loc_FFF65D06  ; XREF OUT: 0xFFF65D06:loc_FFF65D06
  FFF65B96  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF65B9C  F454              btst    #4, [r5].b
  FFF65B9E  3AB800            beq.w   loc_FFF65C56  ; XREF OUT: 0xFFF65C56:loc_FFF65C56
  FFF65BA1  EF01              mov.l   sp, r1
  FFF65BA3  FB228C160100      mov.l   #byte_1168C, r2  ; XREF OUT: 0x0001168C:byte_1168C
  FFF65BA9  6683              mov.l   #8, r3
  FFF65BAB  7F8F              smovf
  FFF65BAD  710108            add     #20h+var_18, sp, r1
  FFF65BB0  FB2294160100      mov.l   #byte_11694, r2  ; XREF OUT: 0x00011694:byte_11694
  FFF65BB6  6683              mov.l   #8, r3
  FFF65BB8  7F8F              smovf
  FFF65BBA  710110            add     #20h+var_10, sp, r1
  FFF65BBD  FB229C160100      mov.l   #byte_1169C, r2  ; XREF OUT: 0x0001169C:byte_1169C
  FFF65BC3  6683              mov.l   #8, r3
  FFF65BC5  7F8F              smovf
  FFF65BC7  710108            add     #20h+var_18, sp, r1
  FFF65BCA  05DB1EFF          bsr.a   sub_FFF57AA5  ; XREF OUT: 0xFFF57AA5:sub_FFF57AA5
  FFF65BCE  6101              cmp     #0, r1
  FFF65BD0  210D              bne.b   loc_FFF65BDD  ; XREF OUT: 0xFFF65BDD:loc_FFF65BDD
  FFF65BD2  710108            add     #20h+var_18, sp, r1
  FFF65BD5  05A31EFF          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF65BD9  6101              cmp     #0, r1
  FFF65BDB  200C              beq.b   loc_FFF65BE7  ; XREF OUT: 0xFFF65BE7:loc_FFF65BE7
loc_FFF65BDD:
  ; XREF IN: 0xFFF65BD0(Code_Near_Jump)
  FFF65BDD  710108            add     #20h+var_18, sp, r1
  FFF65BE0  6683              mov.l   #8, r3
  FFF65BE2  754220            mov.l   #20h, r2 ; ' '
  FFF65BE5  7F88              sstr.b
loc_FFF65BE7:
  ; XREF IN: 0xFFF65BDB(Code_Near_Jump)
  FFF65BE7  710110            add     #20h+var_10, sp, r1
  FFF65BEA  05BB1EFF          bsr.a   sub_FFF57AA5  ; XREF OUT: 0xFFF57AA5:sub_FFF57AA5
  FFF65BEE  6101              cmp     #0, r1
  FFF65BF0  210D              bne.b   loc_FFF65BFD  ; XREF OUT: 0xFFF65BFD:loc_FFF65BFD
  FFF65BF2  710110            add     #20h+var_10, sp, r1
  FFF65BF5  05831EFF          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF65BF9  6101              cmp     #0, r1
  FFF65BFB  200C              beq.b   loc_FFF65C07  ; XREF OUT: 0xFFF65C07:loc_FFF65C07
loc_FFF65BFD:
  ; XREF IN: 0xFFF65BF0(Code_Near_Jump)
  FFF65BFD  710110            add     #20h+var_10, sp, r1
  FFF65C00  6683              mov.l   #8, r3
  FFF65C02  754220            mov.l   #20h, r2 ; ' '
  FFF65C05  7F88              sstr.b
loc_FFF65C07:
  ; XREF IN: 0xFFF65BFB(Code_Near_Jump)
  FFF65C07  710208            add     #20h+var_18, sp, r2
  FFF65C0A  6683              mov.l   #8, r3
  FFF65C0C  EF61              mov.l   r6, r1
  FFF65C0E  7F8F              smovf
  FFF65C10  EF01              mov.l   sp, r1
  FFF65C12  05781EFF          bsr.a   sub_FFF57A8A  ; XREF OUT: 0xFFF57A8A:sub_FFF57A8A
  FFF65C16  6101              cmp     #0, r1
  FFF65C18  3A0301            beq.w   loc_FFF65D1B  ; XREF OUT: 0xFFF65D1B:loc_FFF65D1B
  FFF65C1B  710210            add     #20h+var_10, sp, r2
  FFF65C1E  710108            add     #20h+var_18, sp, r1
  FFF65C21  05101EFF          bsr.a   sub_FFF57A31  ; XREF OUT: 0xFFF57A31:sub_FFF57A31
  FFF65C25  6101              cmp     #0, r1
  FFF65C27  2124              bne.b   loc_FFF65C4B  ; XREF OUT: 0xFFF65C4B:loc_FFF65C4B
  FFF65C29  710110            add     #20h+var_10, sp, r1
  FFF65C2C  05701EFF          bsr.a   sub_FFF57A9C  ; XREF OUT: 0xFFF57A9C:sub_FFF57A9C
  FFF65C30  6101              cmp     #0, r1
  FFF65C32  2119              bne.b   loc_FFF65C4B  ; XREF OUT: 0xFFF65C4B:loc_FFF65C4B
  FFF65C34  710110            add     #20h+var_10, sp, r1
  FFF65C37  05411EFF          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF65C3B  6101              cmp     #0, r1
  FFF65C3D  210E              bne.b   loc_FFF65C4B  ; XREF OUT: 0xFFF65C4B:loc_FFF65C4B
  FFF65C3F  710210            add     #20h+var_10, sp, r2
  FFF65C42  EF71              mov.l   r7, r1
  FFF65C44  05891EFF          bsr.a   sub_FFF57ACD  ; XREF OUT: 0xFFF57ACD:sub_FFF57ACD
  FFF65C48  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF65C4B:
  ; XREF IN: 0xFFF65C27(Code_Near_Jump), 0xFFF65C32(Code_Near_Jump), 0xFFF65C3D(Code_Near_Jump)
  FFF65C4B  EF02              mov.l   sp, r2
  FFF65C4D  6683              mov.l   #8, r3
  FFF65C4F  EF71              mov.l   r7, r1
  FFF65C51  7F8F              smovf
  FFF65C53  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF65C56:
  ; XREF IN: 0xFFF65B9E(Code_Near_Jump)
  FFF65C56  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF65C5C  F450              btst    #0, [r5].b
  FFF65C5E  204B              beq.b   loc_FFF65CA9  ; XREF OUT: 0xFFF65CA9:loc_FFF65CA9
  FFF65C60  056C03FE          bsr.a   sub_FFF45FCC  ; XREF OUT: 0xFFF45FCC:sub_FFF45FCC
  FFF65C64  6101              cmp     #0, r1
  FFF65C66  2043              beq.b   loc_FFF65CA9  ; XREF OUT: 0xFFF65CA9:loc_FFF65CA9
  FFF65C68  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF65C6E  05E641FF          bsr.a   sub_FFF59E54  ; XREF OUT: 0xFFF59E54:sub_FFF59E54
  FFF65C72  6101              cmp     #0, r1
  FFF65C74  2135              bne.b   loc_FFF65CA9  ; XREF OUT: 0xFFF65CA9:loc_FFF65CA9
  FFF65C76  FB52E4E90000      mov.l   #byte_E9E4, r5  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF65C7C  F456              btst    #6, [r5].b
  FFF65C7E  2010              beq.b   loc_FFF65C8E  ; XREF OUT: 0xFFF65C8E:loc_FFF65C8E
  FFF65C80  FB2200EA0000      mov.l   #byte_EA00, r2  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF65C86  6683              mov.l   #8, r3
  FFF65C88  EF61              mov.l   r6, r1
  FFF65C8A  7F8F              smovf
  FFF65C8C  2E0E              bra.b   loc_FFF65C9A  ; XREF OUT: 0xFFF65C9A:loc_FFF65C9A
loc_FFF65C8E:
  ; XREF IN: 0xFFF65C7E(Code_Near_Jump)
  FFF65C8E  FB2208EA0000      mov.l   #byte_EA08, r2  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF65C94  6683              mov.l   #8, r3
  FFF65C96  EF61              mov.l   r6, r1
  FFF65C98  7F8F              smovf
loc_FFF65C9A:
  ; XREF IN: 0xFFF65C8C(Code_Near_Jump)
  FFF65C9A  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF65CA0  6683              mov.l   #8, r3
  FFF65CA2  EF71              mov.l   r7, r1
  FFF65CA4  7F8F              smovf
  FFF65CA6  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF65CA9:
  ; XREF IN: 0xFFF65C5E(Code_Near_Jump), 0xFFF65C66(Code_Near_Jump), 0xFFF65C74(Code_Near_Jump)
  FFF65CA9  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF65CAF  5A45B105          movu.b  5B1h[r4], r5
  FFF65CB3  6105              cmp     #0, r5
  FFF65CB5  203C              beq.b   loc_FFF65CF1  ; XREF OUT: 0xFFF65CF1:loc_FFF65CF1
  FFF65CB7  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF65CBD  710118            add     #20h+var_8, sp, r1
  FFF65CC0  05AD1EFF          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF65CC4  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF65CCA  B14D              movu.b  5[r4], r5
  FFF65CCC  FD74C506          tst     #6, r5
  FFF65CD0  200C              beq.b   loc_FFF65CDC  ; XREF OUT: 0xFFF65CDC:loc_FFF65CDC
  FFF65CD2  710218            add     #20h+var_8, sp, r2
  FFF65CD5  6683              mov.l   #8, r3
  FFF65CD7  EF61              mov.l   r6, r1
  FFF65CD9  7F8F              smovf
  FFF65CDB  0A                bra.s   loc_FFF65CE5  ; XREF OUT: 0xFFF65CE5:loc_FFF65CE5
loc_FFF65CDC:
  ; XREF IN: 0xFFF65CD0(Code_Near_Jump)
  FFF65CDC  EF61              mov.l   r6, r1
  FFF65CDE  6683              mov.l   #8, r3
  FFF65CE0  754220            mov.l   #20h, r2 ; ' '
  FFF65CE3  7F88              sstr.b
loc_FFF65CE5:
  ; XREF IN: 0xFFF65CDB(Code_Near_Jump)
  FFF65CE5  EF71              mov.l   r7, r1
  FFF65CE7  6683              mov.l   #8, r3
  FFF65CE9  754220            mov.l   #20h, r2 ; ' '
  FFF65CEC  7F88              sstr.b
  FFF65CEE  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF65CF1:
  ; XREF IN: 0xFFF65CB5(Code_Near_Jump)
  FFF65CF1  EF61              mov.l   r6, r1
  FFF65CF3  6683              mov.l   #8, r3
  FFF65CF5  754220            mov.l   #20h, r2 ; ' '
  FFF65CF8  7F88              sstr.b
  FFF65CFA  EF71              mov.l   r7, r1
  FFF65CFC  6683              mov.l   #8, r3
  FFF65CFE  754220            mov.l   #20h, r2 ; ' '
  FFF65D01  7F88              sstr.b
  FFF65D03  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF65D06:
  ; XREF IN: 0xFFF65B93(Code_Near_Jump)
  FFF65D06  EF61              mov.l   r6, r1
  FFF65D08  6683              mov.l   #8, r3
  FFF65D0A  754220            mov.l   #20h, r2 ; ' '
  FFF65D0D  7F88              sstr.b
  FFF65D0F  EF71              mov.l   r7, r1
  FFF65D11  6683              mov.l   #8, r3
  FFF65D13  754220            mov.l   #20h, r2 ; ' '
  FFF65D16  7F88              sstr.b
  FFF65D18  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF65D1B:
  ; XREF IN: 0xFFF65C18(Code_Near_Jump)
  FFF65D1B  EF02              mov.l   sp, r2
  FFF65D1D  6683              mov.l   #8, r3
  FFF65D1F  EF71              mov.l   r7, r1
  FFF65D21  7F8F              smovf
  FFF65D23  3F670A            rtsd    #28h, r6-r7
