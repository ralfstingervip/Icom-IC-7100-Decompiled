; ============================================================================
; Function: sub_FFF34DB4
; Address:  0xFFF34DB4 - 0xFFF34ECA (size=278 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34ECA (sub_FFF34ECA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF34BE3 (sub_FFF34BE3) [Code_Near_Call]
;   -> 0xFFF35534 (sub_FFF35534) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF43846 (sub_FFF43846) [Code_Near_Call]
;   -> 0xFFF34D00 (sub_FFF34D00) [Code_Near_Call]
; ============================================================================

sub_FFF34DB4:
  ; XREF IN: 0xFFF34ECA(Code_Near_Call)
  FFF34DB4  6E68              pushm   r6-r8
  FFF34DB6  392DFE            bsr.w   sub_FFF34BE3  ; XREF OUT: 0xFFF34BE3:sub_FFF34BE3
  FFF34DB9  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF34DBF  F456              btst    #6, [r5].b
  FFF34DC1  3AE100            beq.w   loc_FFF34EA2  ; XREF OUT: 0xFFF34EA2:loc_FFF34EA2
  FFF34DC4  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF34DCA  5845              movu.b  [r4], r5
  FFF34DCC  6105              cmp     #0, r5
  FFF34DCE  3BD400            bne.w   loc_FFF34EA2  ; XREF OUT: 0xFFF34EA2:loc_FFF34EA2
  FFF34DD1  396307            bsr.w   sub_FFF35534  ; XREF OUT: 0xFFF35534:sub_FFF35534
  FFF34DD4  EF18              mov.l   r1, r8
  FFF34DD6  76013704          cmp     #437h, r1
  FFF34DDA  2506              bleu.b  loc_FFF34DE0  ; XREF OUT: 0xFFF34DE0:loc_FFF34DE0
  FFF34DDC  FB8A3704          mov.l   #437h, r8
loc_FFF34DE0:
  ; XREF IN: 0xFFF34DDA(Code_Near_Jump)
  FFF34DE0  6611              mov.l   #1, r1
  FFF34DE2  0548EA00          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF34DE6  FB4236340000      mov.l   #byte_3436, r4  ; XREF OUT: 0x00003436:byte_3436
  FFF34DEC  6101              cmp     #0, r1
  FFF34DEE  15                beq.s   loc_FFF34DF3  ; XREF OUT: 0xFFF34DF3:loc_FFF34DF3
  FFF34DEF  F84500            mov.w   #0, [r4]
  FFF34DF2  0B                bra.s   loc_FFF34DF5  ; XREF OUT: 0xFFF34DF5:loc_FFF34DF5
loc_FFF34DF3:
  ; XREF IN: 0xFFF34DEE(Code_Near_Jump)
  FFF34DF3  D348              mov.w   r8, [r4]
loc_FFF34DF5:
  ; XREF IN: 0xFFF34DF2(Code_Near_Jump)
  FFF34DF5  0551EA00          bsr.a   sub_FFF43846  ; XREF OUT: 0xFFF43846:sub_FFF43846
  FFF34DF9  6607              mov.l   #0, r7
  FFF34DFB  6101              cmp     #0, r1
  FFF34DFD  200D              beq.b   loc_FFF34E0A  ; XREF OUT: 0xFFF34E0A:loc_FFF34E0A
  FFF34DFF  FB524E340000      mov.l   #byte_344E, r5  ; XREF OUT: 0x0000344E:byte_344E
  FFF34E05  5C57              movu.w  [r5], r7
  FFF34E07  38A500            bra.w   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
loc_FFF34E0A:
  ; XREF IN: 0xFFF34DFD(Code_Near_Jump)
  FFF34E0A  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF34E10  F457              btst    #7, [r5].b
  FFF34E12  3B9A00            bne.w   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
  FFF34E15  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF34E1B  F457              btst    #7, [r5].b
  FFF34E1D  3B8F00            bne.w   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
  FFF34E20  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF34E26  59454D            movu.b  4Dh[r4], r5
  FFF34E29  6105              cmp     #0, r5
  FFF34E2B  3B8100            bne.w   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
  FFF34E2E  FB52BED50000      mov.l   #byte_D5BE, r5  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF34E34  6601              mov.l   #0, r1
  FFF34E36  5856              movu.b  [r5], r6
  FFF34E38  05F2E900          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF34E3C  6101              cmp     #0, r1
  FFF34E3E  2016              beq.b   loc_FFF34E54  ; XREF OUT: 0xFFF34E54:loc_FFF34E54
  FFF34E40  75562A            cmp     #2Ah, r6 ; '*'
  FFF34E43  2807              bge.b   loc_FFF34E4A  ; XREF OUT: 0xFFF34E4A:loc_FFF34E4A
  FFF34E45  75462A            mov.l   #2Ah, r6 ; '*'
  FFF34E48  2E49              bra.b   loc_FFF34E91  ; XREF OUT: 0xFFF34E91:loc_FFF34E91
loc_FFF34E4A:
  ; XREF IN: 0xFFF34E43(Code_Near_Jump)
  FFF34E4A  755655            cmp     #55h, r6 ; 'U'
  FFF34E4D  2B18              ble.b   loc_FFF34E65  ; XREF OUT: 0xFFF34E65:loc_FFF34E65
  FFF34E4F  754654            mov.l   #54h, r6 ; 'T'
  FFF34E52  2E3F              bra.b   loc_FFF34E91  ; XREF OUT: 0xFFF34E91:loc_FFF34E91
loc_FFF34E54:
  ; XREF IN: 0xFFF34E3E(Code_Near_Jump)
  FFF34E54  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF34E5A  B245              movu.b  8[r4], r5
  FFF34E5C  64F5              and     #0Fh, r5
  FFF34E5E  6185              cmp     #8, r5
  FFF34E60  1D                bne.s   loc_FFF34E65  ; XREF OUT: 0xFFF34E65:loc_FFF34E65
  FFF34E61  FD74462A          max     #2Ah, r6 ; '*'
loc_FFF34E65:
  ; XREF IN: 0xFFF34E4D(Code_Near_Jump), 0xFFF34E60(Code_Near_Jump)
  FFF34E65  5B66              movu.b  r6, r6
  FFF34E67  75562A            cmp     #2Ah, r6 ; '*'
  FFF34E6A  2806              bge.b   loc_FFF34E70  ; XREF OUT: 0xFFF34E70:loc_FFF34E70
  FFF34E6C  6617              mov.l   #1, r7
  FFF34E6E  2E3E              bra.b   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
loc_FFF34E70:
  ; XREF IN: 0xFFF34E6A(Code_Near_Jump)
  FFF34E70  755655            cmp     #55h, r6 ; 'U'
  FFF34E73  291E              blt.b   loc_FFF34E91  ; XREF OUT: 0xFFF34E91:loc_FFF34E91
  FFF34E75  FBF2B0D50000      mov.l   #byte_D5B0, r15  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF34E7B  58F4              movu.b  [r15], r4
  FFF34E7D  FB5238340000      mov.l   #byte_3438, r5  ; XREF OUT: 0x00003438:byte_3438
  FFF34E83  5C55              movu.w  [r5], r5
  FFF34E85  6104              cmp     #0, r4
  FFF34E87  1C                bne.s   loc_FFF34E8B  ; XREF OUT: 0xFFF34E8B:loc_FFF34E8B
  FFF34E88  715516            add     #16h, r5, r5
loc_FFF34E8B:
  ; XREF IN: 0xFFF34E87(Code_Near_Jump)
  FFF34E8B  5F55              movu.w  r5, r5
  FFF34E8D  4758              cmp     r5, r8
  FFF34E8F  2B1D              ble.b   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
loc_FFF34E91:
  ; XREF IN: 0xFFF34E48(Code_Near_Jump), 0xFFF34E52(Code_Near_Jump), 0xFFF34E73(Code_Near_Jump)
  FFF34E91  FBF2B0D50000      mov.l   #byte_D5B0, r15  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF34E97  58F2              movu.b  [r15], r2
  FFF34E99  EF61              mov.l   r6, r1
  FFF34E9B  3965FE            bsr.w   sub_FFF34D00  ; XREF OUT: 0xFFF34D00:sub_FFF34D00
  FFF34E9E  EF17              mov.l   r1, r7
  FFF34EA0  2E0C              bra.b   loc_FFF34EAC  ; XREF OUT: 0xFFF34EAC:loc_FFF34EAC
loc_FFF34EA2:
  ; XREF IN: 0xFFF34DC1(Code_Near_Jump), 0xFFF34DCE(Code_Near_Jump)
  FFF34EA2  6607              mov.l   #0, r7
  FFF34EA4  FB4236340000      mov.l   #byte_3436, r4  ; XREF OUT: 0x00003436:byte_3436
  FFF34EAA  D347              mov.w   r7, [r4]
loc_FFF34EAC:
  ; XREF IN: 0xFFF34E07(Code_Near_Jump), 0xFFF34E12(Code_Near_Jump), 0xFFF34E1D(Code_Near_Jump), 0xFFF34E2B(Code_Near_Jump), 0xFFF34E6E(Code_Near_Jump), 0xFFF34E8F(Code_Near_Jump), 0xFFF34EA0(Code_Near_Jump)
  FFF34EAC  FBF2B0D50000      mov.l   #byte_D5B0, r15  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF34EB2  58F3              movu.b  [r15], r3
  FFF34EB4  5B74              movu.b  r7, r4
  FFF34EB6  4734              cmp     r3, r4
  FFF34EB8  200F              beq.b   loc_FFF34EC7  ; XREF OUT: 0xFFF34EC7:loc_FFF34EC7
  FFF34EBA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF34EC0  F055              bset    #5, [r5].b
  FFF34EC2  6103              cmp     #0, r3
  FFF34EC4  FCD0F0            sceq.b  [r15]
loc_FFF34EC7:
  ; XREF IN: 0xFFF34EB8(Code_Near_Jump)
  FFF34EC7  3F6803            rtsd    #0Ch, r6-r8
