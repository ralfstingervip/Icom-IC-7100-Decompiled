; ============================================================================
; Function: sub_FFF72F1A
; Address:  0xFFF72F1A - 0xFFF7302B (size=273 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7308D (sub_FFF7302B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7220D (sub_FFF7220D) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF72E49 (sub_FFF72E49) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F721: 'FAT: cannot set EOC for FAT%d 0x%x(blk%d)(dev 0x%x)\n'
;   0xFFF9F756: 'FAT: failed to free FAT%d 0x%x\n(dev 0x%x)\n'
;   0xFFF9F781: 'FAT: FAT%d 0x%x is not EOC(0x%x)(dev 0x%x)\n'
; ============================================================================

sub_FFF72F1A:
  ; XREF IN: 0xFFF7308D(Code_Near_Call)
  FFF72F1A  6E6D              pushm   r6-r13
  FFF72F1C  6040              sub     #4, sp
  FFF72F1E  660B              mov.l   #0, r11
  FFF72F20  E30B              mov.l   r11, 4+var_4[sp]
  FFF72F22  ED1A0D            mov.l   34h[r1], r10
  FFF72F25  EF46              mov.l   r4, r6
  FFF72F27  EF3C              mov.l   r3, r12
  FFF72F29  EF27              mov.l   r2, r7
  FFF72F2B  EF18              mov.l   r1, r8
  FFF72F2D  EFBD              mov.l   r11, r13
  FFF72F2F  EDA91E            mov.l   78h[r10], r9
  FFF72F32  6104              cmp     #0, r4
  FFF72F34  2038              beq.b   loc_FFF72F6C  ; XREF OUT: 0xFFF72F6C:loc_FFF72F6C
  FFF72F36  ED0F0C            mov.l   4+arg_8[sp], r15
  FFF72F39  E19016            mov.l   58h[r9], 4+var_4[sp]
  FFF72F3C  7EAF              push.l  r15
  FFF72F3E  AB03              mov.l   8+arg_4[sp], r3
  FFF72F40  710404            add     #8+var_4, sp, r4
  FFF72F43  EF62              mov.l   r6, r2
  FFF72F45  EFA1              mov.l   r10, r1
  FFF72F47  39C6F2            bsr.w   sub_FFF7220D  ; XREF OUT: 0xFFF7220D:sub_FFF7220D
  FFF72F4A  6240              add     #4, sp
  FFF72F4C  711B00            add     #0, r1, r11
  FFF72F4F  201D              beq.b   loc_FFF72F6C  ; XREF OUT: 0xFFF72F6C:loc_FFF72F6C
  FFF72F51  F4AA              push.l  [r10]
  FFF72F53  7EA6              push.l  r6
  FFF72F55  F58A04            push.l  10h[r8]
  FFF72F58  ED0F0F            mov.l   10h+arg_8[sp], r15
  FFF72F5B  7EAF              push.l  r15
  FFF72F5D  FB5221F7F9FF      mov.l   #aFatCannotSetEo, r5; "FAT: cannot set EOC for FAT%d 0x%x(blk%"...  ; XREF OUT: 0xFFF9F721:aFatCannotSetEo
  FFF72F63  7EA5              push.l  r5
  FFF72F65  05657600          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72F69  710014            add     #14h, sp, sp
loc_FFF72F6C:
  ; XREF IN: 0xFFF72F34(Code_Near_Jump), 0xFFF72F4F(Code_Near_Jump)
  FFF72F6C  EF06              mov.l   sp, r6
loc_FFF72F6E:
  ; XREF IN: 0xFFF72FF8(Code_Near_Jump), 0xFFF72FFD(Code_Near_Jump)
  FFF72F6E  06859717          cmp     5Ch[r9].l, r7
  FFF72F72  2305              bltu.b  loc_FFF72F77  ; XREF OUT: 0xFFF72F77:loc_FFF72F77
  FFF72F74  388C00            bra.w   loc_FFF73000  ; XREF OUT: 0xFFF73000:loc_FFF73000
loc_FFF72F77:
  ; XREF IN: 0xFFF72F72(Code_Near_Jump)
  FFF72F77  6127              cmp     #2, r7
  FFF72F79  2205              bgeu.b  loc_FFF72F7E  ; XREF OUT: 0xFFF72F7E:loc_FFF72F7E
  FFF72F7B  388500            bra.w   loc_FFF73000  ; XREF OUT: 0xFFF73000:loc_FFF73000
loc_FFF72F7E:
  ; XREF IN: 0xFFF72F79(Code_Near_Jump)
  FFF72F7E  ED0F0C            mov.l   4+arg_8[sp], r15
  FFF72F81  F80600            mov.l   #0, 4+var_4[sp]
  FFF72F84  7EAF              push.l  r15
  FFF72F86  AB03              mov.l   8+arg_4[sp], r3
  FFF72F88  EF72              mov.l   r7, r2
  FFF72F8A  EFA1              mov.l   r10, r1
  FFF72F8C  EF64              mov.l   r6, r4
  FFF72F8E  397FF2            bsr.w   sub_FFF7220D  ; XREF OUT: 0xFFF7220D:sub_FFF7220D
  FFF72F91  6240              add     #4, sp
  FFF72F93  711D00            add     #0, r1, r13
  FFF72F96  201C              beq.b   loc_FFF72FB2  ; XREF OUT: 0xFFF72FB2:loc_FFF72FB2
  FFF72F98  F4AA              push.l  [r10]
  FFF72F9A  7EA7              push.l  r7
  FFF72F9C  ED0F0E            mov.l   0Ch+arg_8[sp], r15
  FFF72F9F  7EAF              push.l  r15
  FFF72FA1  FB5256F7F9FF      mov.l   #aFatFailedToFre, r5; "FAT: failed to free FAT%d 0x%x\n(dev 0x"...  ; XREF OUT: 0xFFF9F756:aFatFailedToFre
  FFF72FA7  7EA5              push.l  r5
  FFF72FA9  05217600          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72FAD  710010            add     #10h, sp, sp
  FFF72FB0  2E50              bra.b   loc_FFF73000  ; XREF OUT: 0xFFF73000:loc_FFF73000
loc_FFF72FB2:
  ; XREF IN: 0xFFF72F96(Code_Near_Jump)
  FFF72FB2  ED0E0A            mov.l   4+arg_0[sp], r14
  FFF72FB5  610E              cmp     #0, r14
  FFF72FB7  213D              bne.b   loc_FFF72FF4  ; XREF OUT: 0xFFF72FF4:loc_FFF72FF4
  FFF72FB9  ED9527            mov.l   9Ch[r9], r5
  FFF72FBC  755510            cmp     #10h, r5
  FFF72FBF  2823              bge.b   loc_FFF72FE2  ; XREF OUT: 0xFFF72FE2:loc_FFF72FE2
  FFF72FC1  6215              add     #1, r5
  FFF72FC3  E79527            mov.l   r5, 9Ch[r9]
  FFF72FC6  ED9429            mov.l   0A4h[r9], r4
  FFF72FC9  729EA800          add     #0A8h, r9, r14
  FFF72FCD  714501            add     #1, r4, r5
  FFF72FD0  E79529            mov.l   r5, 0A4h[r9]
  FFF72FD3  FE24E7            mov.l   r7, [r4, r14]
  FFF72FD6  ED9529            mov.l   0A4h[r9], r5
  FFF72FD9  755510            cmp     #10h, r5
  FFF72FDC  2906              blt.b   loc_FFF72FE2  ; XREF OUT: 0xFFF72FE2:loc_FFF72FE2
  FFF72FDE  F9962900          mov.l   #0, 0A4h[r9]
loc_FFF72FE2:
  ; XREF IN: 0xFFF72FBF(Code_Near_Jump), 0xFFF72FDC(Code_Near_Jump)
  FFF72FE2  EDA514            mov.l   50h[r10], r5
  FFF72FE5  EFA1              mov.l   r10, r1
  FFF72FE7  6215              add     #1, r5
  FFF72FE9  E7A514            mov.l   r5, 50h[r10]
  FFF72FEC  E7A515            mov.l   r5, 54h[r10]
  FFF72FEF  EF72              mov.l   r7, r2
  FFF72FF1  3958FE            bsr.w   sub_FFF72E49  ; XREF OUT: 0xFFF72E49:sub_FFF72E49
loc_FFF72FF4:
  ; XREF IN: 0xFFF72FB7(Code_Near_Jump)
  FFF72FF4  EC07              mov.l   4+var_4[sp], r7
  FFF72FF6  610C              cmp     #0, r12
  FFF72FF8  3A76FF            beq.w   loc_FFF72F6E  ; XREF OUT: 0xFFF72F6E:loc_FFF72F6E
  FFF72FFB  601C              sub     #1, r12
  FFF72FFD  3B71FF            bne.w   loc_FFF72F6E  ; XREF OUT: 0xFFF72F6E:loc_FFF72F6E
loc_FFF73000:
  ; XREF IN: 0xFFF72F74(Code_Near_Jump), 0xFFF72F7B(Code_Near_Jump), 0xFFF72FB0(Code_Near_Jump)
  FFF73000  06859716          cmp     58h[r9].l, r7
  FFF73004  201D              beq.b   loc_FFF73021  ; XREF OUT: 0xFFF73021:loc_FFF73021
  FFF73006  F4AA              push.l  [r10]
  FFF73008  F50A01            push.l  8+var_4[sp]
  FFF7300B  7EA7              push.l  r7
  FFF7300D  ED0F0F            mov.l   10h+arg_8[sp], r15
  FFF73010  7EAF              push.l  r15
  FFF73012  FB5281F7F9FF      mov.l   #aFatFatD0xXIsNo, r5; "FAT: FAT%d 0x%x is not EOC(0x%x)(dev 0x"...  ; XREF OUT: 0xFFF9F781:aFatFatD0xXIsNo
  FFF73018  7EA5              push.l  r5
  FFF7301A  05B07500          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF7301E  710014            add     #14h, sp, sp
loc_FFF73021:
  ; XREF IN: 0xFFF73004(Code_Near_Jump)
  FFF73021  610B              cmp     #0, r11
  FFF73023  1B                bne.s   loc_FFF73026  ; XREF OUT: 0xFFF73026:loc_FFF73026
  FFF73024  EFDB              mov.l   r13, r11
loc_FFF73026:
  ; XREF IN: 0xFFF73023(Code_Near_Jump)
  FFF73026  EFB1              mov.l   r11, r1
  FFF73028  3F6D09            rtsd    #24h, r6-r13
