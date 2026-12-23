; ============================================================================
; Function: sub_FFF5FD3D
; Address:  0xFFF5FD3D - 0xFFF5FEE6 (size=425 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FD30 (sub_FFF5FD0A) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF78E48 (sub_FFF78E48) [Code_Near_Call]
;   -> 0xFFF78A9E (sub_FFF78A9E) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF79182 (sub_FFF79182) [Code_Near_Call]
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Call]
;   -> 0xFFF79322 (sub_FFF79322) [Code_Near_Call]
; ============================================================================

sub_FFF5FD3D:
  ; XREF IN: 0xFFF5FD30(Code_Near_Call), 0xFFF5FE69(Code_Near_Call)
  FFF5FD3D  6E6A              pushm   r6-r10
  FFF5FD3F  7200BCFE          add     #-144h, sp, sp
  FFF5FD43  EF29              mov.l   r2, r9
  FFF5FD45  EF17              mov.l   r1, r7
  FFF5FD47  EF01              mov.l   sp, r1
  FFF5FD49  754338            mov.l   #38h, r3 ; '8'
  FFF5FD4C  6602              mov.l   #0, r2
  FFF5FD4E  7F88              sstr.b
  FFF5FD50  EF71              mov.l   r7, r1
  FFF5FD52  EF92              mov.l   r9, r2
  FFF5FD54  05F49001          bsr.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
  FFF5FD58  EF16              mov.l   r1, r6
  FFF5FD5A  7601F5B9          cmp     #-460Bh, r1
  FFF5FD5E  3B8301            bne.w   loc_FFF5FEE1  ; XREF OUT: 0xFFF5FEE1:loc_FFF5FEE1
  FFF5FD61  6606              mov.l   #0, r6
  FFF5FD63  E7064D            mov.l   r6, 144h+var_10[sp]
  FFF5FD66  FB3A0001          mov.l   #100h, r3
  FFF5FD6A  EF62              mov.l   r6, r2
  FFF5FD6C  EF71              mov.l   r7, r1
  FFF5FD6E  EF94              mov.l   r9, r4
  FFF5FD70  052E8D01          bsr.a   sub_FFF78A9E  ; XREF OUT: 0xFFF78A9E:sub_FFF78A9E
  FFF5FD74  EF18              mov.l   r1, r8
  FFF5FD76  710138            add     #144h+var_10C, sp, r1
  FFF5FD79  754337            mov.l   #37h, r3 ; '7'
  FFF5FD7C  A781              mov.l   r1, 144h+var_CC[sp]
  FFF5FD7E  D7033E            mov.w   r3, 144h+var_C8[sp]
  FFF5FD81  E70627            mov.l   r6, 144h+var_A8[sp]
  FFF5FD84  EF62              mov.l   r6, r2
  FFF5FD86  7F88              sstr.b
  FFF5FD88  720AA400          add     #144h+var_A0, sp, r10
  FFF5FD8C  380101            bra.w   loc_FFF5FE8D  ; XREF OUT: 0xFFF5FE8D:loc_FFF5FE8D
loc_FFF5FD8F:
  ; XREF IN: 0xFFF5FE9A(Code_Near_Jump)
  FFF5FD8F  59057E            movu.b  144h+var_C6[sp], r5
  FFF5FD92  6115              cmp     #1, r5
  FFF5FD94  10                beq.s   loc_FFF5FD9C  ; XREF OUT: 0xFFF5FD9C:loc_FFF5FD9C
  FFF5FD95  6125              cmp     #2, r5
  FFF5FD97  2078              beq.b   locret_FFF5FE0F  ; XREF OUT: 0xFFF5FE0F:locret_FFF5FE0F
  FFF5FD99  38D500            bra.w   loc_FFF5FE6E  ; XREF OUT: 0xFFF5FE6E:loc_FFF5FE6E
loc_FFF5FD9C:
  ; XREF IN: 0xFFF5FD94(Code_Near_Jump)
  FFF5FD9C  FB66FF            mov.l   #-1, r6
  FFF5FD9F  EFA1              mov.l   r10, r1
  FFF5FDA1  EF72              mov.l   r7, r2
  FFF5FDA3  EF63              mov.l   r6, r3
  FFF5FDA5  7F87              smovu
  FFF5FDA7  7201A400          add     #144h+var_A0, sp, r1
  FFF5FDAB  6602              mov.l   #0, r2
  FFF5FDAD  EF63              mov.l   r6, r3
  FFF5FDAF  7F80              suntil.b
  FFF5FDB1  FB22C0EFF9FF      mov.l   #asc_FFF9EFC0, r2; "\\"  ; XREF OUT: 0xFFF9EFC0:asc_FFF9EFC0
  FFF5FDB7  6011              sub     #1, r1
  FFF5FDB9  7F87              smovu
  FFF5FDBB  7201A400          add     #144h+var_A0, sp, r1
  FFF5FDBF  6602              mov.l   #0, r2
  FFF5FDC1  EF63              mov.l   r6, r3
  FFF5FDC3  7F80              suntil.b
  FFF5FDC5  AF82              mov.l   144h+var_CC[sp], r2
  FFF5FDC7  6011              sub     #1, r1
  FFF5FDC9  7F87              smovu
  FFF5FDCB  EF01              mov.l   sp, r1
  FFF5FDCD  392DD0            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5FDD0  E5002703          mov.l   144h+var_A8[sp], 144h+var_138[sp]
  FFF5FDD4  EFA1              mov.l   r10, r1
  FFF5FDD6  EF02              mov.l   sp, r2
  FFF5FDD8  05709001          bsr.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
  FFF5FDDC  711600            add     #0, r1, r6
  FFF5FDDF  3A8F00            beq.w   loc_FFF5FE6E  ; XREF OUT: 0xFFF5FE6E:loc_FFF5FE6E
  FFF5FDE2  EFA1              mov.l   r10, r1
  FFF5FDE4  7202DC00          add     #144h+var_68, sp, r2
  FFF5FDE8  05B89201          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF5FDEC  EFA1              mov.l   r10, r1
  FFF5FDEE  72021001          add     #144h+var_34, sp, r2
  FFF5FDF2  05909301          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
  FFF5FDF6  EFA1              mov.l   r10, r1
  FFF5FDF8  EF02              mov.l   sp, r2
  FFF5FDFA  054E9001          bsr.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
  FFF5FDFE  711600            add     #0, r1, r6
  FFF5FE01  206D              beq.b   loc_FFF5FE6E  ; XREF OUT: 0xFFF5FE6E:loc_FFF5FE6E
  FFF5FE03  EFA1              mov.l   r10, r1
  FFF5FE05  7202DC00          add     #144h+var_68, sp, r2
  FFF5FE09  05799301          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
  FFF5FE0D  2E61              bra.b   loc_FFF5FE6E  ; XREF OUT: 0xFFF5FE6E:loc_FFF5FE6E
locret_FFF5FE0F:
  ; XREF IN: 0xFFF5FD97(Code_Near_Jump)
  FFF5FE0F  AF81              mov.l   144h+var_CC[sp], r1
  FFF5FE11  FB2290EFF9FF      mov.l   #unk_FFF9EF90, r2  ; XREF OUT: 0xFFF9EF90:unk_FFF9EF90
  FFF5FE17  FB36FF            mov.l   #-1, r3
  FFF5FE1A  7F83              scmpu
  FFF5FE1C  2052              beq.b   loc_FFF5FE6E  ; XREF OUT: 0xFFF5FE6E:loc_FFF5FE6E
  FFF5FE1E  AF81              mov.l   144h+var_CC[sp], r1
  FFF5FE20  FB2292EFF9FF      mov.l   #unk_FFF9EF92, r2  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF5FE26  FB36FF            mov.l   #-1, r3
  FFF5FE29  7F83              scmpu
  FFF5FE2B  2043              beq.b   loc_FFF5FE6E  ; XREF OUT: 0xFFF5FE6E:loc_FFF5FE6E
  FFF5FE2D  FB66FF            mov.l   #-1, r6
  FFF5FE30  EFA1              mov.l   r10, r1
  FFF5FE32  EF72              mov.l   r7, r2
  FFF5FE34  EF63              mov.l   r6, r3
  FFF5FE36  7F87              smovu
  FFF5FE38  7201A400          add     #144h+var_A0, sp, r1
  FFF5FE3C  6602              mov.l   #0, r2
  FFF5FE3E  EF63              mov.l   r6, r3
  FFF5FE40  7F80              suntil.b
  FFF5FE42  FB22C0EFF9FF      mov.l   #asc_FFF9EFC0, r2; "\\"  ; XREF OUT: 0xFFF9EFC0:asc_FFF9EFC0
  FFF5FE48  6011              sub     #1, r1
  FFF5FE4A  7F87              smovu
  FFF5FE4C  7201A400          add     #144h+var_A0, sp, r1
  FFF5FE50  6602              mov.l   #0, r2
  FFF5FE52  EF63              mov.l   r6, r3
  FFF5FE54  7F80              suntil.b
  FFF5FE56  AF82              mov.l   144h+var_CC[sp], r2
  FFF5FE58  6011              sub     #1, r1
  FFF5FE5A  7F87              smovu
  FFF5FE5C  EF01              mov.l   sp, r1
  FFF5FE5E  399CCF            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5FE61  E5002703          mov.l   144h+var_A8[sp], 144h+var_138[sp]
  FFF5FE65  EFA1              mov.l   r10, r1
  FFF5FE67  EF02              mov.l   sp, r2
  FFF5FE69  39D4FE            bsr.w   sub_FFF5FD3D  ; XREF OUT: 0xFFF5FD3D:sub_FFF5FD3D
  FFF5FE6C  EF16              mov.l   r1, r6
loc_FFF5FE6E:
  ; XREF IN: 0xFFF5FD99(Code_Near_Jump), 0xFFF5FDDF(Code_Near_Jump), 0xFFF5FE01(Code_Near_Jump), 0xFFF5FE0D(Code_Near_Jump), 0xFFF5FE1C(Code_Near_Jump), 0xFFF5FE2B(Code_Near_Jump)
  FFF5FE6E  6106              cmp     #0, r6
  FFF5FE70  200C              beq.b   locret_FFF5FE7C  ; XREF OUT: 0xFFF5FE7C:locret_FFF5FE7C
  FFF5FE72  6602              mov.l   #0, r2
  FFF5FE74  EF81              mov.l   r8, r1
  FFF5FE76  05759401          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
  FFF5FE7A  2E67              bra.b   loc_FFF5FEE1  ; XREF OUT: 0xFFF5FEE1:loc_FFF5FEE1
locret_FFF5FE7C:
  ; XREF IN: 0xFFF5FE70(Code_Near_Jump)
  FFF5FE7C  AF81              mov.l   144h+var_CC[sp], r1
  FFF5FE7E  754337            mov.l   #37h, r3 ; '7'
  FFF5FE81  6602              mov.l   #0, r2
  FFF5FE83  7F88              sstr.b
  FFF5FE85  F9053E37          mov.w   #37h, 144h+var_C8[sp] ; '7'
  FFF5FE89  E5002827          mov.l   144h+var_A4[sp], 144h+var_A8[sp]
loc_FFF5FE8D:
  ; XREF IN: 0xFFF5FD8C(Code_Near_Jump)
  FFF5FE8D  EF81              mov.l   r8, r1
  FFF5FE8F  710270            add     #144h+var_D4, sp, r2
  FFF5FE92  05909401          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF5FE96  6101              cmp     #0, r1
  FFF5FE98  2B05              ble.b   loc_FFF5FE9D  ; XREF OUT: 0xFFF5FE9D:loc_FFF5FE9D
  FFF5FE9A  38F5FE            bra.w   loc_FFF5FD8F  ; XREF OUT: 0xFFF5FD8F:loc_FFF5FD8F
loc_FFF5FE9D:
  ; XREF IN: 0xFFF5FE98(Code_Near_Jump)
  FFF5FE9D  6602              mov.l   #0, r2
  FFF5FE9F  EF81              mov.l   r8, r1
  FFF5FEA1  054A9401          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
  FFF5FEA5  6106              cmp     #0, r6
  FFF5FEA7  213A              bne.b   loc_FFF5FEE1  ; XREF OUT: 0xFFF5FEE1:loc_FFF5FEE1
  FFF5FEA9  EF71              mov.l   r7, r1
  FFF5FEAB  EF92              mov.l   r9, r2
  FFF5FEAD  059B8F01          bsr.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
  FFF5FEB1  711600            add     #0, r1, r6
  FFF5FEB4  202D              beq.b   loc_FFF5FEE1  ; XREF OUT: 0xFFF5FEE1:loc_FFF5FEE1
  FFF5FEB6  7202DC00          add     #144h+var_68, sp, r2
  FFF5FEBA  EF71              mov.l   r7, r1
  FFF5FEBC  05E49101          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF5FEC0  72021001          add     #144h+var_34, sp, r2
  FFF5FEC4  EF71              mov.l   r7, r1
  FFF5FEC6  05BC9201          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
  FFF5FECA  EF71              mov.l   r7, r1
  FFF5FECC  EF92              mov.l   r9, r2
  FFF5FECE  057A8F01          bsr.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
  FFF5FED2  711600            add     #0, r1, r6
  FFF5FED5  200C              beq.b   loc_FFF5FEE1  ; XREF OUT: 0xFFF5FEE1:loc_FFF5FEE1
  FFF5FED7  7202DC00          add     #144h+var_68, sp, r2
  FFF5FEDB  EF71              mov.l   r7, r1
  FFF5FEDD  05A59201          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
loc_FFF5FEE1:
  ; XREF IN: 0xFFF5FD5E(Code_Near_Jump), 0xFFF5FE7A(Code_Near_Jump), 0xFFF5FEA7(Code_Near_Jump), 0xFFF5FEB4(Code_Near_Jump), 0xFFF5FED5(Code_Near_Jump)
  FFF5FEE1  EF61              mov.l   r6, r1
  FFF5FEE3  3F6A56            rtsd    #158h, r6-r10
