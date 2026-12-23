; ============================================================================
; Function: sub_FFF0D49E
; Address:  0xFFF0D49E - 0xFFF0D4A6 (size=213 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D542 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF3F9EA (sub_FFF3F9EA) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D49E..0xFFF0D4A6 ---
sub_FFF0D49E:
  ; XREF IN: 0xFFF0D542(Code_Near_Call)
  FFF0D49E  5B11              movu.b  r1, r1
  FFF0D4A0  5B22              movu.b  r2, r2
  FFF0D4A2  045F2603          bra.a   loc_FFF3FB01  ; XREF OUT: 0xFFF3FB01:loc_FFF3FB01
; --- Chunk 0xFFF3FB01..0xFFF3FBCE ---
loc_FFF3FB01:
  ; XREF IN: 0xFFF0D4A2(Code_Near_Jump)
  FFF3FB01  6E6D              pushm   r6-r13
  FFF3FB03  7100E0            add     #-20h, sp, sp
  FFF3FB06  FB82C3890000      mov.l   #byte_89C3, r8  ; XREF OUT: 0x000089C3:byte_89C3
  FFF3FB0C  718F0E            add     #0Eh, r8, r15
  FFF3FB0F  E70F02            mov.l   r15, 40h+var_38[sp]
  FFF3FB12  660A              mov.l   #0, r10
  FFF3FB14  62EF              add     #0Eh, r15
  FFF3FB16  E70F03            mov.l   r15, 40h+var_34[sp]
  FFF3FB19  73AD2CC401        add     #1C42Ch, r10, r13
  FFF3FB1E  73ACE6C301        add     #1C3E6h, r10, r12
  FFF3FB23  73ABA0C301        add     #1C3A0h, r10, r11
  FFF3FB28  EF17              mov.l   r1, r7
  FFF3FB2A  8102              mov.b   r2, 40h+var_3C[sp]
  FFF3FB2C  3E0405            mov.l   #5, 40h+var_30[sp]
loc_FFF3FB2F:
  ; XREF IN: 0xFFF3FBC8(Code_Near_Jump)
  FFF3FB2F  6604              mov.l   #0, r4
  FFF3FB31  C304              mov.b   r4, 40h+var_40[sp]
  FFF3FB33  FF014B            sub     r4, r11, r1
  FFF3FB36  66E3              mov.l   #0Eh, r3
  FFF3FB38  EF82              mov.l   r8, r2
  FFF3FB3A  A109              mov.l   r1, 40h+var_2C[sp]
  FFF3FB3C  05727AFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FB40  6605              mov.l   #0, r5
  FFF3FB42  A882              mov.l   40h+var_38[sp], r2
  FFF3FB44  FF015C            sub     r5, r12, r1
  FFF3FB47  66E3              mov.l   #0Eh, r3
  FFF3FB49  A181              mov.l   r1, 40h+var_28[sp]
  FFF3FB4B  05637AFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FB4F  6605              mov.l   #0, r5
  FFF3FB51  A88A              mov.l   40h+var_34[sp], r2
  FFF3FB53  FF015D            sub     r5, r13, r1
  FFF3FB56  754337            mov.l   #37h, r3 ; '7'
  FFF3FB59  A189              mov.l   r1, 40h+var_24[sp]
  FFF3FB5B  05537AFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FB5F  6616              mov.l   #1, r6
  FFF3FB61  EF09              mov.l   sp, r9
loc_FFF3FB63:
  ; XREF IN: 0xFFF3FB8E(Code_Near_Jump)
  FFF3FB63  610A              cmp     #0, r10
  FFF3FB65  16                beq.s   loc_FFF3FB6B  ; XREF OUT: 0xFFF3FB6B:loc_FFF3FB6B
  FFF3FB66  755664            cmp     #64h, r6 ; 'd'
  FFF3FB69  2820              bge.b   loc_FFF3FB89  ; XREF OUT: 0xFFF3FB89:loc_FFF3FB89
loc_FFF3FB6B:
  ; XREF IN: 0xFFF3FB65(Code_Near_Jump)
  FFF3FB6B  7162FF            add     #-1, r6, r2
  FFF3FB6E  EF81              mov.l   r8, r1
  FFF3FB70  0519AFFD          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF3FB74  6101              cmp     #0, r1
  FFF3FB76  2113              bne.b   loc_FFF3FB89  ; XREF OUT: 0xFFF3FB89:loc_FFF3FB89
  FFF3FB78  7EA9              push.l  r9
  FFF3FB7A  B204              movu.b  44h+var_3C[sp], r4
  FFF3FB7C  5B73              movu.b  r7, r3
  FFF3FB7E  EFA1              mov.l   r10, r1
  FFF3FB80  EF62              mov.l   r6, r2
  FFF3FB82  3968FE            bsr.w   sub_FFF3F9EA  ; XREF OUT: 0xFFF3F9EA:sub_FFF3F9EA
  FFF3FB85  6240              add     #4, sp
  FFF3FB87  EF17              mov.l   r1, r7
loc_FFF3FB89:
  ; XREF IN: 0xFFF3FB69(Code_Near_Jump), 0xFFF3FB76(Code_Near_Jump)
  FFF3FB89  6216              add     #1, r6
  FFF3FB8B  75566D            cmp     #6Dh, r6 ; 'm'
  FFF3FB8E  2BD5              ble.b   loc_FFF3FB63  ; XREF OUT: 0xFFF3FB63:loc_FFF3FB63
  FFF3FB90  5804              movu.b  40h+var_40[sp], r4
  FFF3FB92  6104              cmp     #0, r4
  FFF3FB94  2021              beq.b   loc_FFF3FBB5  ; XREF OUT: 0xFFF3FBB5:loc_FFF3FBB5
  FFF3FB96  A909              mov.l   40h+var_2C[sp], r1
  FFF3FB98  66E3              mov.l   #0Eh, r3
  FFF3FB9A  EF82              mov.l   r8, r2
  FFF3FB9C  05B179FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF3FBA0  A981              mov.l   40h+var_28[sp], r1
  FFF3FBA2  A882              mov.l   40h+var_38[sp], r2
  FFF3FBA4  66E3              mov.l   #0Eh, r3
  FFF3FBA6  05A779FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF3FBAA  A989              mov.l   40h+var_24[sp], r1
  FFF3FBAC  A88A              mov.l   40h+var_34[sp], r2
  FFF3FBAE  754337            mov.l   #37h, r3 ; '7'
  FFF3FBB1  059C79FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF3FBB5:
  ; XREF IN: 0xFFF3FB94(Code_Near_Jump)
  FFF3FBB5  ED0E04            mov.l   40h+var_30[sp], r14
  FFF3FBB8  621A              add     #1, r10
  FFF3FBBA  62EB              add     #0Eh, r11
  FFF3FBBC  62EC              add     #0Eh, r12
  FFF3FBBE  71DD37            add     #37h, r13, r13 ; '7'
  FFF3FBC1  5B71              movu.b  r7, r1
  FFF3FBC3  601E              sub     #1, r14
  FFF3FBC5  E70E04            mov.l   r14, 40h+var_30[sp]
  FFF3FBC8  3B67FF            bne.w   loc_FFF3FB2F  ; XREF OUT: 0xFFF3FB2F:loc_FFF3FB2F
  FFF3FBCB  3F6D10            rtsd    #40h, r6-r13 ; '@'
