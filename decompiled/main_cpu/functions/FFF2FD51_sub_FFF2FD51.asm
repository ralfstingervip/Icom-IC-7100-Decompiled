; ============================================================================
; Function: sub_FFF2FD51
; Address:  0xFFF2FD51 - 0xFFF2FE66 (size=277 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF30676 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30B78 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30DD4 (sub_FFF30BDD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1B592 (sub_FFF1B592) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EA36: 'km/h'
;   0xFFF9EA3F: 'knot'
; ============================================================================

sub_FFF2FD51:
  ; XREF IN: 0xFFF30676(Code_Near_Call), 0xFFF30B78(Code_Near_Call), 0xFFF30DD4(Code_Near_Call)
  FFF2FD51  6E6A              pushm   r6-r10
  FFF2FD53  60C0              sub     #0Ch, sp
  FFF2FD55  5F26              movu.w  r2, r6
  FFF2FD57  EF38              mov.l   r3, r8
  FFF2FD59  660A              mov.l   #0, r10
  FFF2FD5B  6683              mov.l   #8, r3
  FFF2FD5D  754220            mov.l   #20h, r2 ; ' '
  FFF2FD60  EF17              mov.l   r1, r7
  FFF2FD62  EFA9              mov.l   r10, r9
  FFF2FD64  7F88              sstr.b
  FFF2FD66  5B88              movu.b  r8, r8
  FFF2FD68  FD745802          min     #2, r8
  FFF2FD6C  5B88              movu.b  r8, r8
  FFF2FD6E  7706FFFF00        cmp     #0FFFFh, r6
  FFF2FD73  3AAF00            beq.w   loc_FFF2FE22  ; XREF OUT: 0xFFF2FE22:loc_FFF2FE22
  FFF2FD76  6108              cmp     #0, r8
  FFF2FD78  2113              bne.b   loc_FFF2FD8B  ; XREF OUT: 0xFFF2FD8B:loc_FFF2FD8B
  FFF2FD7A  6604              mov.l   #0, r4
  FFF2FD7C  6613              mov.l   #1, r3
  FFF2FD7E  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF2FD83  EF61              mov.l   r6, r1
  FFF2FD85  050DB8FE          bsr.a   sub_FFF1B592  ; XREF OUT: 0xFFF1B592:sub_FFF1B592
  FFF2FD89  EF16              mov.l   r1, r6
loc_FFF2FD8B:
  ; XREF IN: 0xFFF2FD78(Code_Near_Jump)
  FFF2FD8B  6118              cmp     #1, r8
  FFF2FD8D  2113              bne.b   loc_FFF2FDA0  ; XREF OUT: 0xFFF2FDA0:loc_FFF2FDA0
  FFF2FD8F  6624              mov.l   #2, r4
  FFF2FD91  6613              mov.l   #1, r3
  FFF2FD93  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF2FD98  EF61              mov.l   r6, r1
  FFF2FD9A  05F8B7FE          bsr.a   sub_FFF1B592  ; XREF OUT: 0xFFF1B592:sub_FFF1B592
  FFF2FD9E  EF16              mov.l   r1, r6
loc_FFF2FDA0:
  ; XREF IN: 0xFFF2FD8D(Code_Near_Jump)
  FFF2FDA0  EF01              mov.l   sp, r1
  FFF2FDA2  6633              mov.l   #3, r3
  FFF2FDA4  EF62              mov.l   r6, r2
  FFF2FDA6  0564ACFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2FDAA  EF02              mov.l   sp, r2
  FFF2FDAC  710104            add     #0Ch+var_8, sp, r1
  FFF2FDAF  6633              mov.l   #3, r3
  FFF2FDB1  0521AFFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2FDB5  7606E803          cmp     #3E8h, r6
  FFF2FDB9  222A              bgeu.b  loc_FFF2FDE3  ; XREF OUT: 0xFFF2FDE3:loc_FFF2FDE3
  FFF2FDBB  B18D              movu.b  0Ch+var_5[sp], r5
  FFF2FDBD  C375              mov.b   r5, [r7]
  FFF2FDBF  755530            cmp     #30h, r5 ; '0'
  FFF2FDC2  13                beq.s   loc_FFF2FDC5  ; XREF OUT: 0xFFF2FDC5:loc_FFF2FDC5
  FFF2FDC3  6619              mov.l   #1, r9
loc_FFF2FDC5:
  ; XREF IN: 0xFFF2FDC2(Code_Near_Jump)
  FFF2FDC5  B205              movu.b  0Ch+var_4[sp], r5
  FFF2FDC7  FE0975            mov.b   r5, [r9, r7]
  FFF2FDCA  6219              add     #1, r9
  FFF2FDCC  75452E            mov.l   #2Eh, r5 ; '.'
  FFF2FDCF  5B99              movu.b  r9, r9
  FFF2FDD1  FE0975            mov.b   r5, [r9, r7]
  FFF2FDD4  6219              add     #1, r9
  FFF2FDD6  B20D              movu.b  0Ch+var_3[sp], r5
  FFF2FDD8  5B99              movu.b  r9, r9
  FFF2FDDA  FE0975            mov.b   r5, [r9, r7]
  FFF2FDDD  6219              add     #1, r9
  FFF2FDDF  5B99              movu.b  r9, r9
  FFF2FDE1  2E4C              bra.b   loc_FFF2FE2D  ; XREF OUT: 0xFFF2FE2D:loc_FFF2FE2D
loc_FFF2FDE3:
  ; XREF IN: 0xFFF2FDB9(Code_Near_Jump)
  FFF2FDE3  7706A08601        cmp     #186A0h, r6
  FFF2FDE8  230D              bltu.b  loc_FFF2FDF5  ; XREF OUT: 0xFFF2FDF5:loc_FFF2FDF5
  FFF2FDEA  EF71              mov.l   r7, r1
  FFF2FDEC  6643              mov.l   #4, r3
  FFF2FDEE  75422A            mov.l   #2Ah, r2 ; '*'
  FFF2FDF1  7F88              sstr.b
  FFF2FDF3  2E38              bra.b   loc_FFF2FE2B  ; XREF OUT: 0xFFF2FE2B:loc_FFF2FE2B
loc_FFF2FDF5:
  ; XREF IN: 0xFFF2FDE8(Code_Near_Jump), 0xFFF2FE07(Code_Near_Jump)
  FFF2FDF5  5BAA              movu.b  r10, r10
  FFF2FDF7  614A              cmp     #4, r10
  FFF2FDF9  2210              bgeu.b  loc_FFF2FE09  ; XREF OUT: 0xFFF2FE09:loc_FFF2FE09
  FFF2FDFB  710304            add     #0Ch+var_8, sp, r3
  FFF2FDFE  FECA35            movu.b  [r10, r3], r5
  FFF2FE01  755530            cmp     #30h, r5 ; '0'
  FFF2FE04  1D                bne.s   loc_FFF2FE09  ; XREF OUT: 0xFFF2FE09:loc_FFF2FE09
  FFF2FE05  621A              add     #1, r10
  FFF2FE07  2EEE              bra.b   loc_FFF2FDF5  ; XREF OUT: 0xFFF2FDF5:loc_FFF2FDF5
loc_FFF2FE09:
  ; XREF IN: 0xFFF2FDF9(Code_Near_Jump), 0xFFF2FE04(Code_Near_Jump), 0xFFF2FE20(Code_Near_Jump)
  FFF2FE09  5B99              movu.b  r9, r9
  FFF2FE0B  FF2179            add     r7, r9, r1
  FFF2FE0E  615A              cmp     #5, r10
  FFF2FE10  2220              bgeu.b  loc_FFF2FE30  ; XREF OUT: 0xFFF2FE30:loc_FFF2FE30
  FFF2FE12  710404            add     #0Ch+var_8, sp, r4
  FFF2FE15  FECA45            movu.b  [r10, r4], r5
  FFF2FE18  621A              add     #1, r10
  FFF2FE1A  C315              mov.b   r5, [r1]
  FFF2FE1C  5BAA              movu.b  r10, r10
  FFF2FE1E  6219              add     #1, r9
  FFF2FE20  2EE9              bra.b   loc_FFF2FE09  ; XREF OUT: 0xFFF2FE09:loc_FFF2FE09
loc_FFF2FE22:
  ; XREF IN: 0xFFF2FD73(Code_Near_Jump)
  FFF2FE22  EF71              mov.l   r7, r1
  FFF2FE24  6643              mov.l   #4, r3
  FFF2FE26  754214            mov.l   #14h, r2
  FFF2FE29  7F88              sstr.b
loc_FFF2FE2B:
  ; XREF IN: 0xFFF2FDF3(Code_Near_Jump)
  FFF2FE2B  6649              mov.l   #4, r9
loc_FFF2FE2D:
  ; XREF IN: 0xFFF2FDE1(Code_Near_Jump)
  FFF2FE2D  FF2179            add     r7, r9, r1
loc_FFF2FE30:
  ; XREF IN: 0xFFF2FE10(Code_Near_Jump)
  FFF2FE30  6108              cmp     #0, r8
  FFF2FE32  19                bne.s   loc_FFF2FE3B  ; XREF OUT: 0xFFF2FE3B:loc_FFF2FE3B
  FFF2FE33  FB4236EAF9FF      mov.l   #aKmH, r4; "km/h"  ; XREF OUT: 0xFFF9EA36:aKmH
  FFF2FE39  2E17              bra.b   loc_FFF2FE50  ; XREF OUT: 0xFFF2FE50:loc_FFF2FE50
loc_FFF2FE3B:
  ; XREF IN: 0xFFF2FE32(Code_Near_Jump)
  FFF2FE3B  6118              cmp     #1, r8
  FFF2FE3D  210D              bne.b   loc_FFF2FE4A  ; XREF OUT: 0xFFF2FE4A:loc_FFF2FE4A
  FFF2FE3F  FB223BEAF9FF      mov.l   #aMph, r2; "mph"  ; XREF OUT: 0xFFF9EA3B:aMph
  FFF2FE45  6633              mov.l   #3, r3
  FFF2FE47  7F8F              smovf
  FFF2FE49  09                bra.s   loc_FFF2FE52  ; XREF OUT: 0xFFF2FE52:loc_FFF2FE52
loc_FFF2FE4A:
  ; XREF IN: 0xFFF2FE3D(Code_Near_Jump)
  FFF2FE4A  FB423FEAF9FF      mov.l   #aKnot, r4; "knot"  ; XREF OUT: 0xFFF9EA3F:aKnot
loc_FFF2FE50:
  ; XREF IN: 0xFFF2FE39(Code_Near_Jump)
  FFF2FE50  E041              mov.l   [r4], [r1]
loc_FFF2FE52:
  ; XREF IN: 0xFFF2FE49(Code_Near_Jump)
  FFF2FE52  66F4              mov.l   #0Fh, r4
  FFF2FE54  754330            mov.l   #30h, r3 ; '0'
  FFF2FE57  6682              mov.l   #8, r2
  FFF2FE59  EF71              mov.l   r7, r1
  FFF2FE5B  05F881FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FE5F  6249              add     #4, r9
  FFF2FE61  5B91              movu.b  r9, r1
  FFF2FE63  3F6A08            rtsd    #20h, r6-r10
