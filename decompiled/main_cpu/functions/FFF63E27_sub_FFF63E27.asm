; ============================================================================
; Function: sub_FFF63E27
; Address:  0xFFF63E27 - 0xFFF63FA0 (size=377 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63DB1 (sub_FFF63D4F) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF651DE (sub_FFF651DE) [Code_Near_Call]
;   -> 0xFFF5E4A0 (sub_FFF5E4A0) [Code_Near_Call]
;   -> 0xFFF63CF6 (sub_FFF63CF6) [Code_Near_Call]
;   -> 0xFFF639A5 (sub_FFF639A5) [Code_Near_Call]
; ============================================================================

sub_FFF63E27:
  ; XREF IN: 0xFFF63DB1(Code_Near_Call)
  FFF63E27  6E6A              pushm   r6-r10
  FFF63E29  F82400            mov.b   #0, [r2]
  FFF63E2C  FBF20D1A0100      mov.l   #byte_11A0D, r15  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF63E32  58F5              movu.b  [r15], r5
  FFF63E34  EF49              mov.l   r4, r9
  FFF63E36  EF38              mov.l   r3, r8
  FFF63E38  EF27              mov.l   r2, r7
  FFF63E3A  EF1A              mov.l   r1, r10
  FFF63E3C  6105              cmp     #0, r5
  FFF63E3E  2012              beq.b   loc_FFF63E50  ; XREF OUT: 0xFFF63E50:loc_FFF63E50
  FFF63E40  6135              cmp     #3, r5
  FFF63E42  200E              beq.b   loc_FFF63E50  ; XREF OUT: 0xFFF63E50:loc_FFF63E50
  FFF63E44  6604              mov.l   #0, r4
  FFF63E46  EF42              mov.l   r4, r2
  FFF63E48  FB1289180100      mov.l   #byte_11889, r1  ; XREF OUT: 0x00011889:byte_11889
  FFF63E4E  2E6C              bra.b   loc_FFF63EBA  ; XREF OUT: 0xFFF63EBA:loc_FFF63EBA
loc_FFF63E50:
  ; XREF IN: 0xFFF63E3E(Code_Near_Jump), 0xFFF63E42(Code_Near_Jump)
  FFF63E50  FB621C78F8FF      mov.l   #unk_FFF8781C, r6  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63E56  A8EC              mov.l   0Ch[r6], r4
  FFF63E58  5845              movu.b  [r4], r5
  FFF63E5A  6105              cmp     #0, r5
  FFF63E5C  200C              beq.b   loc_FFF63E68  ; XREF OUT: 0xFFF63E68:loc_FFF63E68
  FFF63E5E  A965              mov.l   10h[r6], r5
  FFF63E60  EC54              mov.l   [r5], r4
  FFF63E62  0685640F          cmp     3Ch[r6].l, r4
  FFF63E66  2111              bne.b   loc_FFF63E77  ; XREF OUT: 0xFFF63E77:loc_FFF63E77
loc_FFF63E68:
  ; XREF IN: 0xFFF63E5C(Code_Near_Jump)
  FFF63E68  AA64              mov.l   20h[r6], r4
  FFF63E6A  EC45              mov.l   [r4], r5
  FFF63E6C  6105              cmp     #0, r5
  FFF63E6E  295B              blt.b   loc_FFF63EC9  ; XREF OUT: 0xFFF63EC9:loc_FFF63EC9
  FFF63E70  77053F420F        cmp     #0F423Fh, r5
  FFF63E75  2454              bgtu.b  loc_FFF63EC9  ; XREF OUT: 0xFFF63EC9:loc_FFF63EC9
loc_FFF63E77:
  ; XREF IN: 0xFFF63E66(Code_Near_Jump)
  FFF63E77  A86D              mov.l   4[r6], r5
  FFF63E79  FB12D0190000      mov.l   #byte_19D0, r1  ; XREF OUT: 0x000019D0:byte_19D0
  FFF63E7F  C058              mov.b   [r5], [r8]
  FFF63E81  05798FFF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF63E85  A86C              mov.l   4[r6], r4
  FFF63E87  AAE1              mov.l   28h[r6], r1
  FFF63E89  5845              movu.b  [r4], r5
  FFF63E8B  6105              cmp     #0, r5
  FFF63E8D  210E              bne.b   loc_FFF63E9B  ; XREF OUT: 0xFFF63E9B:loc_FFF63E9B
  FFF63E8F  A964              mov.l   10h[r6], r4
  FFF63E91  EC45              mov.l   [r4], r5
  FFF63E93  0685650F          cmp     3Ch[r6].l, r5
  FFF63E97  14                beq.s   loc_FFF63E9B  ; XREF OUT: 0xFFF63E9B:loc_FFF63E9B
  FFF63E98  6602              mov.l   #0, r2
  FFF63E9A  0B                bra.s   loc_FFF63E9D  ; XREF OUT: 0xFFF63E9D:loc_FFF63E9D
loc_FFF63E9B:
  ; XREF IN: 0xFFF63E8D(Code_Near_Jump), 0xFFF63E97(Code_Near_Jump)
  FFF63E9B  6612              mov.l   #1, r2
loc_FFF63E9D:
  ; XREF IN: 0xFFF63E9A(Code_Near_Jump)
  FFF63E9D  05411300          bsr.a   sub_FFF651DE  ; XREF OUT: 0xFFF651DE:sub_FFF651DE
  FFF63EA1  FB42D0190000      mov.l   #byte_19D0, r4  ; XREF OUT: 0x000019D0:byte_19D0
  FFF63EA7  AA65              mov.l   20h[r6], r5
  FFF63EA9  A0C1              mov.l   r1, 8[r4]
  FFF63EAB  E45401            mov.l   [r5], 4[r4]
  FFF63EAE  FB1289180100      mov.l   #byte_11889, r1  ; XREF OUT: 0x00011889:byte_11889
  FFF63EB4  FB2299180100      mov.l   #byte_11899, r2  ; XREF OUT: 0x00011899:byte_11899
loc_FFF63EBA:
  ; XREF IN: 0xFFF63E4E(Code_Near_Jump)
  FFF63EBA  FB5221180100      mov.l   #byte_11821, r5  ; XREF OUT: 0x00011821:byte_11821
  FFF63EC0  5853              movu.b  [r5], r3
  FFF63EC2  05DEA5FF          bsr.a   sub_FFF5E4A0  ; XREF OUT: 0xFFF5E4A0:sub_FFF5E4A0
  FFF63EC6  C371              mov.b   r1, [r7]
  FFF63EC8  0C                bra.s   loc_FFF63ECC  ; XREF OUT: 0xFFF63ECC:loc_FFF63ECC
loc_FFF63EC9:
  ; XREF IN: 0xFFF63E6E(Code_Near_Jump), 0xFFF63E75(Code_Near_Jump)
  FFF63EC9  F874F4            mov.b   #-0Ch, [r7]
loc_FFF63ECC:
  ; XREF IN: 0xFFF63EC8(Code_Near_Jump)
  FFF63ECC  CC75              mov.b   [r7], r5
  FFF63ECE  6105              cmp     #0, r5
  FFF63ED0  3BCD00            bne.w   loc_FFF63F9D  ; XREF OUT: 0xFFF63F9D:loc_FFF63F9D
  FFF63ED3  3923FE            bsr.w   sub_FFF63CF6  ; XREF OUT: 0xFFF63CF6:sub_FFF63CF6
  FFF63ED6  C371              mov.b   r1, [r7]
  FFF63ED8  6101              cmp     #0, r1
  FFF63EDA  3BC300            bne.w   loc_FFF63F9D  ; XREF OUT: 0xFFF63F9D:loc_FFF63F9D
  FFF63EDD  FB4230190000      mov.l   #byte_1930, r4  ; XREF OUT: 0x00001930:byte_1930
  FFF63EE3  EC45              mov.l   [r4], r5
  FFF63EE5  6125              cmp     #2, r5
  FFF63EE7  2208              bgeu.b  loc_FFF63EEF  ; XREF OUT: 0xFFF63EEF:loc_FFF63EEF
  FFF63EE9  F874F9            mov.b   #-7, [r7]
  FFF63EEC  3F6A05            rtsd    #14h, r6-r10
loc_FFF63EEF:
  ; XREF IN: 0xFFF63EE7(Code_Near_Jump)
  FFF63EEF  FBF20D1A0100      mov.l   #byte_11A0D, r15  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF63EF5  58F5              movu.b  [r15], r5
  FFF63EF7  6105              cmp     #0, r5
  FFF63EF9  16                beq.s   loc_FFF63EFF  ; XREF OUT: 0xFFF63EFF:loc_FFF63EFF
  FFF63EFA  6135              cmp     #3, r5
  FFF63EFC  3B8400            bne.w   loc_FFF63F80  ; XREF OUT: 0xFFF63F80:loc_FFF63F80
loc_FFF63EFF:
  ; XREF IN: 0xFFF63EF9(Code_Near_Jump)
  FFF63EFF  FBF21C78F8FF      mov.l   #unk_FFF8781C, r15  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63F05  EDF501            mov.l   4[r15], r5
  FFF63F08  5854              movu.b  [r5], r4
  FFF63F0A  5885              movu.b  [r8], r5
  FFF63F0C  4745              cmp     r4, r5
  FFF63F0E  2057              beq.b   loc_FFF63F65  ; XREF OUT: 0xFFF63F65:loc_FFF63F65
  FFF63F10  6105              cmp     #0, r5
  FFF63F12  2148              bne.b   loc_FFF63F5A  ; XREF OUT: 0xFFF63F5A:loc_FFF63F5A
  FFF63F14  FB12AB160100      mov.l   #byte_116AB, r1  ; XREF OUT: 0x000116AB:byte_116AB
  FFF63F1A  6602              mov.l   #0, r2
  FFF63F1C  FB36FF            mov.l   #-1, r3
  FFF63F1F  7F80              suntil.b
  FFF63F21  FB26FE            mov.l   #-2, r2
  FFF63F24  4332              sub     r3, r2
  FFF63F26  FB42AB160100      mov.l   #byte_116AB, r4  ; XREF OUT: 0x000116AB:byte_116AB
  FFF63F2C  7123E8            add     #-18h, r2, r3
  FFF63F2F  71451A            add     #1Ah, r4, r5
  FFF63F32  714419            add     #19h, r4, r4
  FFF63F35  5B33              movu.b  r3, r3
  FFF63F37  4745              cmp     r4, r5
  FFF63F39  2A0A              bgt.b   loc_FFF63F43  ; XREF OUT: 0xFFF63F43:loc_FFF63F43
  FFF63F3B  EF51              mov.l   r5, r1
  FFF63F3D  EF42              mov.l   r4, r2
  FFF63F3F  7F8F              smovf
  FFF63F41  2E0E              bra.b   loc_FFF63F4F  ; XREF OUT: 0xFFF63F4F:loc_FFF63F4F
loc_FFF63F43:
  ; XREF IN: 0xFFF63F39(Code_Near_Jump)
  FFF63F43  FF2153            add     r5, r3, r1
  FFF63F46  FF2243            add     r4, r3, r2
  FFF63F49  6011              sub     #1, r1
  FFF63F4B  6012              sub     #1, r2
  FFF63F4D  7F8B              smovb
loc_FFF63F4F:
  ; XREF IN: 0xFFF63F41(Code_Near_Jump)
  FFF63F4F  FBF21C78F8FF      mov.l   #unk_FFF8781C, r15  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63F55  EDF501            mov.l   4[r15], r5
  FFF63F58  5854              movu.b  [r5], r4
loc_FFF63F5A:
  ; XREF IN: 0xFFF63F12(Code_Near_Jump)
  FFF63F5A  714540            add     #40h, r4, r5 ; '@'
  FFF63F5D  FB42AB160100      mov.l   #byte_116AB, r4  ; XREF OUT: 0x000116AB:byte_116AB
  FFF63F63  864D              mov.b   r5, 19h[r4]
loc_FFF63F65:
  ; XREF IN: 0xFFF63F0E(Code_Near_Jump)
  FFF63F65  EDF509            mov.l   24h[r15], r5
  FFF63F68  FB32D0190000      mov.l   #byte_19D0, r3  ; XREF OUT: 0x000019D0:byte_19D0
  FFF63F6E  E535040D          mov.l   10h[r3], 34h[r5]
  FFF63F72  EDF409            mov.l   24h[r15], r4
  FFF63F75  AB4D              mov.l   34h[r4], r5
  FFF63F77  6105              cmp     #0, r5
  FFF63F79  1F                bne.s   loc_FFF63F80  ; XREF OUT: 0xFFF63F80:loc_FFF63F80
  FFF63F7A  EDF506            mov.l   18h[r15], r5
  FFF63F7D  E4540D            mov.l   [r5], 34h[r4]
loc_FFF63F80:
  ; XREF IN: 0xFFF63EFC(Code_Near_Jump), 0xFFF63F79(Code_Near_Jump)
  FFF63F80  EFA1              mov.l   r10, r1
  FFF63F82  EF92              mov.l   r9, r2
  FFF63F84  3921FA            bsr.w   sub_FFF639A5  ; XREF OUT: 0xFFF639A5:sub_FFF639A5
  FFF63F87  C371              mov.b   r1, [r7]
  FFF63F89  6101              cmp     #0, r1
  FFF63F8B  11                beq.s   loc_FFF63F94  ; XREF OUT: 0xFFF63F94:loc_FFF63F94
  FFF63F8C  A985              mov.l   arg_0[sp], r5
  FFF63F8E  F85401            mov.b   #1, [r5]
  FFF63F91  3F6A05            rtsd    #14h, r6-r10
loc_FFF63F94:
  ; XREF IN: 0xFFF63F8B(Code_Near_Jump)
  FFF63F94  A98D              mov.l   arg_4[sp], r5
  FFF63F96  F85600            mov.l   #0, [r5]
  FFF63F99  AA05              mov.l   arg_8[sp], r5
  FFF63F9B  E095              mov.l   [r9], [r5]
loc_FFF63F9D:
  ; XREF IN: 0xFFF63ED0(Code_Near_Jump), 0xFFF63EDA(Code_Near_Jump)
  FFF63F9D  3F6A05            rtsd    #14h, r6-r10
