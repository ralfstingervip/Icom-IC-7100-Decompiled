; ============================================================================
; Function: sub_FFF32F4A
; Address:  0xFFF32F4A - 0xFFF330C1 (size=375 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F169 (sub_FFF2E6C3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF33178 (sub_FFF33178) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EB95: '.wav'
; ============================================================================

sub_FFF32F4A:
  ; XREF IN: 0xFFF2F169(Code_Near_Call)
  FFF32F4A  6E6A              pushm   r6-r10
  FFF32F4C  6607              mov.l   #0, r7
  FFF32F4E  EF39              mov.l   r3, r9
  FFF32F50  EF2A              mov.l   r2, r10
  FFF32F52  EF72              mov.l   r7, r2
  FFF32F54  FB36FF            mov.l   #-1, r3
  FFF32F57  EF18              mov.l   r1, r8
  FFF32F59  EF16              mov.l   r1, r6
  FFF32F5B  7F80              suntil.b
  FFF32F5D  FB46FE            mov.l   #-2, r4
  FFF32F60  4334              sub     r3, r4
  FFF32F62  755413            cmp     #13h, r4
  FFF32F65  3B5701            bne.w   loc_FFF330BC  ; XREF OUT: 0xFFF330BC:loc_FFF330BC
  FFF32F68  6617              mov.l   #1, r7
  FFF32F6A  6644              mov.l   #4, r4
loc_FFF32F6C:
  ; XREF IN: 0xFFF32F7C(Code_Near_Jump)
  FFF32F6C  5865              movu.b  [r6], r5
  FFF32F6E  755530            cmp     #30h, r5 ; '0'
  FFF32F71  2910              blt.b   loc_FFF32F81  ; XREF OUT: 0xFFF32F81:loc_FFF32F81
  FFF32F73  755539            cmp     #39h, r5 ; '9'
  FFF32F76  2A0B              bgt.b   loc_FFF32F81  ; XREF OUT: 0xFFF32F81:loc_FFF32F81
  FFF32F78  6216              add     #1, r6
  FFF32F7A  6014              sub     #1, r4
  FFF32F7C  21F0              bne.b   loc_FFF32F6C  ; XREF OUT: 0xFFF32F6C:loc_FFF32F6C
  FFF32F7E  5865              movu.b  [r6], r5
  FFF32F80  0B                bra.s   loc_FFF32F83  ; XREF OUT: 0xFFF32F83:loc_FFF32F83
loc_FFF32F81:
  ; XREF IN: 0xFFF32F71(Code_Near_Jump), 0xFFF32F76(Code_Near_Jump)
  FFF32F81  6607              mov.l   #0, r7
loc_FFF32F83:
  ; XREF IN: 0xFFF32F80(Code_Near_Jump)
  FFF32F83  755530            cmp     #30h, r5 ; '0'
  FFF32F86  2805              bge.b   loc_FFF32F8B  ; XREF OUT: 0xFFF32F8B:loc_FFF32F8B
  FFF32F88  383201            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32F8B:
  ; XREF IN: 0xFFF32F86(Code_Near_Jump)
  FFF32F8B  755531            cmp     #31h, r5 ; '1'
  FFF32F8E  2B05              ble.b   loc_FFF32F93  ; XREF OUT: 0xFFF32F93:loc_FFF32F93
  FFF32F90  382A01            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32F93:
  ; XREF IN: 0xFFF32F8E(Code_Near_Jump)
  FFF32F93  6216              add     #1, r6
  FFF32F95  5865              movu.b  [r6], r5
  FFF32F97  755530            cmp     #30h, r5 ; '0'
  FFF32F9A  2805              bge.b   loc_FFF32F9F  ; XREF OUT: 0xFFF32F9F:loc_FFF32F9F
  FFF32F9C  381E01            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32F9F:
  ; XREF IN: 0xFFF32F9A(Code_Near_Jump)
  FFF32F9F  755539            cmp     #39h, r5 ; '9'
  FFF32FA2  2B05              ble.b   loc_FFF32FA7  ; XREF OUT: 0xFFF32FA7:loc_FFF32FA7
  FFF32FA4  381601            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FA7:
  ; XREF IN: 0xFFF32FA2(Code_Near_Jump)
  FFF32FA7  6216              add     #1, r6
  FFF32FA9  5865              movu.b  [r6], r5
  FFF32FAB  755530            cmp     #30h, r5 ; '0'
  FFF32FAE  2805              bge.b   loc_FFF32FB3  ; XREF OUT: 0xFFF32FB3:loc_FFF32FB3
  FFF32FB0  380A01            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FB3:
  ; XREF IN: 0xFFF32FAE(Code_Near_Jump)
  FFF32FB3  755533            cmp     #33h, r5 ; '3'
  FFF32FB6  2B05              ble.b   loc_FFF32FBB  ; XREF OUT: 0xFFF32FBB:loc_FFF32FBB
  FFF32FB8  380201            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FBB:
  ; XREF IN: 0xFFF32FB6(Code_Near_Jump)
  FFF32FBB  6216              add     #1, r6
  FFF32FBD  5865              movu.b  [r6], r5
  FFF32FBF  755530            cmp     #30h, r5 ; '0'
  FFF32FC2  2805              bge.b   loc_FFF32FC7  ; XREF OUT: 0xFFF32FC7:loc_FFF32FC7
  FFF32FC4  38F600            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FC7:
  ; XREF IN: 0xFFF32FC2(Code_Near_Jump)
  FFF32FC7  755539            cmp     #39h, r5 ; '9'
  FFF32FCA  2B05              ble.b   loc_FFF32FCF  ; XREF OUT: 0xFFF32FCF:loc_FFF32FCF
  FFF32FCC  38EE00            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FCF:
  ; XREF IN: 0xFFF32FCA(Code_Near_Jump)
  FFF32FCF  6216              add     #1, r6
  FFF32FD1  5865              movu.b  [r6], r5
  FFF32FD3  75555F            cmp     #5Fh, r5 ; '_'
  FFF32FD6  3BE400            bne.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
  FFF32FD9  6216              add     #1, r6
  FFF32FDB  5865              movu.b  [r6], r5
  FFF32FDD  755530            cmp     #30h, r5 ; '0'
  FFF32FE0  2805              bge.b   loc_FFF32FE5  ; XREF OUT: 0xFFF32FE5:loc_FFF32FE5
  FFF32FE2  38D800            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FE5:
  ; XREF IN: 0xFFF32FE0(Code_Near_Jump)
  FFF32FE5  755532            cmp     #32h, r5 ; '2'
  FFF32FE8  2B05              ble.b   loc_FFF32FED  ; XREF OUT: 0xFFF32FED:loc_FFF32FED
  FFF32FEA  38D000            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FED:
  ; XREF IN: 0xFFF32FE8(Code_Near_Jump)
  FFF32FED  6216              add     #1, r6
  FFF32FEF  5865              movu.b  [r6], r5
  FFF32FF1  755530            cmp     #30h, r5 ; '0'
  FFF32FF4  2805              bge.b   loc_FFF32FF9  ; XREF OUT: 0xFFF32FF9:loc_FFF32FF9
  FFF32FF6  38C400            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF32FF9:
  ; XREF IN: 0xFFF32FF4(Code_Near_Jump)
  FFF32FF9  755539            cmp     #39h, r5 ; '9'
  FFF32FFC  2B05              ble.b   loc_FFF33001  ; XREF OUT: 0xFFF33001:loc_FFF33001
  FFF32FFE  38BC00            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF33001:
  ; XREF IN: 0xFFF32FFC(Code_Near_Jump)
  FFF33001  6216              add     #1, r6
  FFF33003  5865              movu.b  [r6], r5
  FFF33005  755530            cmp     #30h, r5 ; '0'
  FFF33008  2805              bge.b   loc_FFF3300D  ; XREF OUT: 0xFFF3300D:loc_FFF3300D
  FFF3300A  38B000            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF3300D:
  ; XREF IN: 0xFFF33008(Code_Near_Jump)
  FFF3300D  755535            cmp     #35h, r5 ; '5'
  FFF33010  2B05              ble.b   loc_FFF33015  ; XREF OUT: 0xFFF33015:loc_FFF33015
  FFF33012  38A800            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF33015:
  ; XREF IN: 0xFFF33010(Code_Near_Jump)
  FFF33015  6216              add     #1, r6
  FFF33017  5865              movu.b  [r6], r5
  FFF33019  755530            cmp     #30h, r5 ; '0'
  FFF3301C  2805              bge.b   loc_FFF33021  ; XREF OUT: 0xFFF33021:loc_FFF33021
  FFF3301E  389C00            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF33021:
  ; XREF IN: 0xFFF3301C(Code_Near_Jump)
  FFF33021  755539            cmp     #39h, r5 ; '9'
  FFF33024  2B05              ble.b   loc_FFF33029  ; XREF OUT: 0xFFF33029:loc_FFF33029
  FFF33026  389400            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF33029:
  ; XREF IN: 0xFFF33024(Code_Near_Jump)
  FFF33029  6216              add     #1, r6
  FFF3302B  5865              movu.b  [r6], r5
  FFF3302D  755530            cmp     #30h, r5 ; '0'
  FFF33030  2805              bge.b   loc_FFF33035  ; XREF OUT: 0xFFF33035:loc_FFF33035
  FFF33032  388800            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF33035:
  ; XREF IN: 0xFFF33030(Code_Near_Jump)
  FFF33035  755535            cmp     #35h, r5 ; '5'
  FFF33038  2B05              ble.b   loc_FFF3303D  ; XREF OUT: 0xFFF3303D:loc_FFF3303D
  FFF3303A  388000            bra.w   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
loc_FFF3303D:
  ; XREF IN: 0xFFF33038(Code_Near_Jump)
  FFF3303D  6216              add     #1, r6
  FFF3303F  5865              movu.b  [r6], r5
  FFF33041  755530            cmp     #30h, r5 ; '0'
  FFF33044  2976              blt.b   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
  FFF33046  755539            cmp     #39h, r5 ; '9'
  FFF33049  2A71              bgt.b   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
  FFF3304B  FB2295EBF9FF      mov.l   #aWav, r2; ".wav"  ; XREF OUT: 0xFFF9EB95:aWav
  FFF33051  716101            add     #1, r6, r1
  FFF33054  6643              mov.l   #4, r3
  FFF33056  05A58504          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF3305A  6101              cmp     #0, r1
  FFF3305C  215E              bne.b   loc_FFF330BA  ; XREF OUT: 0xFFF330BA:loc_FFF330BA
  FFF3305E  6107              cmp     #0, r7
  FFF33060  205C              beq.b   loc_FFF330BC  ; XREF OUT: 0xFFF330BC:loc_FFF330BC
  FFF33062  6643              mov.l   #4, r3
  FFF33064  EF82              mov.l   r8, r2
  FFF33066  EFA1              mov.l   r10, r1
  FFF33068  391001            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF3306B  F9A4042F          mov.b   #2Fh, 4[r10] ; '/'
  FFF3306F  718204            add     #4, r8, r2
  FFF33072  71A105            add     #5, r10, r1
  FFF33075  6623              mov.l   #2, r3
  FFF33077  390101            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF3307A  F9A4072F          mov.b   #2Fh, 7[r10] ; '/'
  FFF3307E  718206            add     #6, r8, r2
  FFF33081  71A108            add     #8, r10, r1
  FFF33084  6623              mov.l   #2, r3
  FFF33086  39F200            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF33089  718209            add     #9, r8, r2
  FFF3308C  6623              mov.l   #2, r3
  FFF3308E  EF91              mov.l   r9, r1
  FFF33090  39E800            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF33093  5895              movu.b  [r9], r5
  FFF33095  61F5              cmp     #0Fh, r5
  FFF33097  1C                bne.s   loc_FFF3309B  ; XREF OUT: 0xFFF3309B:loc_FFF3309B
  FFF33098  F89404            mov.b   #4, [r9]
loc_FFF3309B:
  ; XREF IN: 0xFFF33097(Code_Near_Jump)
  FFF3309B  F994023A          mov.b   #3Ah, 2[r9] ; ':'
  FFF3309F  71820B            add     #0Bh, r8, r2
  FFF330A2  719103            add     #3, r9, r1
  FFF330A5  6623              mov.l   #2, r3
  FFF330A7  39D100            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF330AA  F994053A          mov.b   #3Ah, 5[r9] ; ':'
  FFF330AE  71820D            add     #0Dh, r8, r2
  FFF330B1  719106            add     #6, r9, r1
  FFF330B4  6623              mov.l   #2, r3
  FFF330B6  39C200            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF330B9  0B                bra.s   loc_FFF330BC  ; XREF OUT: 0xFFF330BC:loc_FFF330BC
loc_FFF330BA:
  ; XREF IN: 0xFFF32F88(Code_Near_Jump), 0xFFF32F90(Code_Near_Jump), 0xFFF32F9C(Code_Near_Jump), 0xFFF32FA4(Code_Near_Jump), 0xFFF32FB0(Code_Near_Jump), 0xFFF32FB8(Code_Near_Jump), 0xFFF32FC4(Code_Near_Jump), 0xFFF32FCC(Code_Near_Jump), ... (+14)
  FFF330BA  6607              mov.l   #0, r7
loc_FFF330BC:
  ; XREF IN: 0xFFF32F65(Code_Near_Jump), 0xFFF33060(Code_Near_Jump), 0xFFF330B9(Code_Near_Jump)
  FFF330BC  EF71              mov.l   r7, r1
  FFF330BE  3F6A05            rtsd    #14h, r6-r10
