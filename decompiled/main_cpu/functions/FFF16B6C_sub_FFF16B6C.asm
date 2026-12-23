; ============================================================================
; Function: sub_FFF16B6C
; Address:  0xFFF16B6C - 0xFFF16C84 (size=280 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1698F (sub_FFF16962) [Code_Near_Call]
;   <- 0xFFF23D12 (sub_FFF23CCC) [Code_Near_Call]
;   <- 0xFFF23DE0 (sub_FFF23DA8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF16A45 (sub_FFF16A45) [Code_Near_Call]
;   -> 0xFFF1733D (sub_FFF1733D) [Code_Near_Call]
; ============================================================================

sub_FFF16B6C:
  ; XREF IN: 0xFFF1698F(Code_Near_Call), 0xFFF23D12(Code_Near_Call), 0xFFF23DE0(Code_Near_Call)
  FFF16B6C  6E6A              pushm   r6-r10
  FFF16B6E  FBA248060000      mov.l   #byte_648, r10  ; XREF OUT: 0x00000648:byte_648
  FFF16B74  59A508            movu.b  8[r10], r5
  FFF16B77  EF26              mov.l   r2, r6
  FFF16B79  EF17              mov.l   r1, r7
  FFF16B7B  6105              cmp     #0, r5
  FFF16B7D  3B9900            bne.w   loc_FFF16C16  ; XREF OUT: 0xFFF16C16:loc_FFF16C16
  FFF16B80  39C5FE            bsr.w   sub_FFF16A45  ; XREF OUT: 0xFFF16A45:sub_FFF16A45
  FFF16B83  FBF240050000      mov.l   #byte_540, r15  ; XREF OUT: 0x00000540:byte_540
  FFF16B89  FB822A060000      mov.l   #byte_62A, r8  ; XREF OUT: 0x0000062A:byte_62A
  FFF16B8F  FB720C060000      mov.l   #byte_60C, r7  ; XREF OUT: 0x0000060C:byte_60C
  FFF16B95  EDF503            mov.l   0Ch[r15], r5
  FFF16B98  59A308            movu.b  8[r10], r3
  FFF16B9B  EF82              mov.l   r8, r2
  FFF16B9D  EF71              mov.l   r7, r1
  FFF16B9F  EF64              mov.l   r6, r4
  FFF16BA1  7F15              jsr     r5
  FFF16BA3  EF16              mov.l   r1, r6
  FFF16BA5  EF71              mov.l   r7, r1
  FFF16BA7  399607            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF16BAA  EF81              mov.l   r8, r1
  FFF16BAC  399107            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF16BAF  6106              cmp     #0, r6
  FFF16BB1  2127              bne.b   loc_FFF16BD8  ; XREF OUT: 0xFFF16BD8:loc_FFF16BD8
  FFF16BB3  F9A40801          mov.b   #1, 8[r10]
  FFF16BB7  E3A8              mov.l   r8, [r10]
  FFF16BB9  F9A40500          mov.b   #0, 5[r10]
  FFF16BBD  FB1220060000      mov.l   #byte_620, r1  ; XREF OUT: 0x00000620:byte_620
  FFF16BC3  EF72              mov.l   r7, r2
  FFF16BC5  66A3              mov.l   #0Ah, r3
  FFF16BC7  7F8F              smovf
  FFF16BC9  FB123E060000      mov.l   #byte_63E, r1  ; XREF OUT: 0x0000063E:byte_63E
  FFF16BCF  EF82              mov.l   r8, r2
  FFF16BD1  66A3              mov.l   #0Ah, r3
  FFF16BD3  7F8F              smovf
  FFF16BD5  388400            bra.w   loc_FFF16C59  ; XREF OUT: 0xFFF16C59:loc_FFF16C59
loc_FFF16BD8:
  ; XREF IN: 0xFFF16BB1(Code_Near_Jump)
  FFF16BD8  6116              cmp     #1, r6
  FFF16BDA  212A              bne.b   loc_FFF16C04  ; XREF OUT: 0xFFF16C04:loc_FFF16C04
  FFF16BDC  EF81              mov.l   r8, r1
  FFF16BDE  EF72              mov.l   r7, r2
  FFF16BE0  66A3              mov.l   #0Ah, r3
  FFF16BE2  7F8F              smovf
  FFF16BE4  FB1220060000      mov.l   #byte_620, r1  ; XREF OUT: 0x00000620:byte_620
  FFF16BEA  EF72              mov.l   r7, r2
  FFF16BEC  66A3              mov.l   #0Ah, r3
  FFF16BEE  7F8F              smovf
  FFF16BF0  FB123E060000      mov.l   #byte_63E, r1  ; XREF OUT: 0x0000063E:byte_63E
  FFF16BF6  EF72              mov.l   r7, r2
  FFF16BF8  66A3              mov.l   #0Ah, r3
  FFF16BFA  7F8F              smovf
  FFF16BFC  F9A40801          mov.b   #1, 8[r10]
  FFF16C00  E3A8              mov.l   r8, [r10]
  FFF16C02  2E53              bra.b   loc_FFF16C55  ; XREF OUT: 0xFFF16C55:loc_FFF16C55
loc_FFF16C04:
  ; XREF IN: 0xFFF16BDA(Code_Near_Jump)
  FFF16C04  F9A40500          mov.b   #0, 5[r10]
  FFF16C08  EF71              mov.l   r7, r1
  FFF16C0A  FB2220060000      mov.l   #byte_620, r2  ; XREF OUT: 0x00000620:byte_620
  FFF16C10  66A3              mov.l   #0Ah, r3
  FFF16C12  7F8F              smovf
  FFF16C14  2E69              bra.b   loc_FFF16C7D  ; XREF OUT: 0xFFF16C7D:loc_FFF16C7D
loc_FFF16C16:
  ; XREF IN: 0xFFF16B7D(Code_Near_Jump)
  FFF16C16  392FFE            bsr.w   sub_FFF16A45  ; XREF OUT: 0xFFF16A45:sub_FFF16A45
  FFF16C19  FBF240050000      mov.l   #byte_540, r15  ; XREF OUT: 0x00000540:byte_540
  FFF16C1F  FB822A060000      mov.l   #byte_62A, r8  ; XREF OUT: 0x0000062A:byte_62A
  FFF16C25  FB920C060000      mov.l   #byte_60C, r9  ; XREF OUT: 0x0000060C:byte_60C
  FFF16C2B  59A308            movu.b  8[r10], r3
  FFF16C2E  EDF503            mov.l   0Ch[r15], r5
  FFF16C31  EF82              mov.l   r8, r2
  FFF16C33  EF91              mov.l   r9, r1
  FFF16C35  EF64              mov.l   r6, r4
  FFF16C37  7F15              jsr     r5
  FFF16C39  EF16              mov.l   r1, r6
  FFF16C3B  EF91              mov.l   r9, r1
  FFF16C3D  390007            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF16C40  EF81              mov.l   r8, r1
  FFF16C42  39FB06            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF16C45  6106              cmp     #0, r6
  FFF16C47  2126              bne.b   loc_FFF16C6D  ; XREF OUT: 0xFFF16C6D:loc_FFF16C6D
  FFF16C49  5B77              movu.b  r7, r7
  FFF16C4B  6107              cmp     #0, r7
  FFF16C4D  2110              bne.b   loc_FFF16C5D  ; XREF OUT: 0xFFF16C5D:loc_FFF16C5D
  FFF16C4F  F9A40800          mov.b   #0, 8[r10]
  FFF16C53  E3A9              mov.l   r9, [r10]
loc_FFF16C55:
  ; XREF IN: 0xFFF16C02(Code_Near_Jump)
  FFF16C55  F9A40500          mov.b   #0, 5[r10]
loc_FFF16C59:
  ; XREF IN: 0xFFF16BD5(Code_Near_Jump)
  FFF16C59  6616              mov.l   #1, r6
  FFF16C5B  2E24              bra.b   loc_FFF16C7F  ; XREF OUT: 0xFFF16C7F:loc_FFF16C7F
loc_FFF16C5D:
  ; XREF IN: 0xFFF16C4D(Code_Near_Jump)
  FFF16C5D  FB123E060000      mov.l   #byte_63E, r1  ; XREF OUT: 0x0000063E:byte_63E
  FFF16C63  EF82              mov.l   r8, r2
  FFF16C65  66A3              mov.l   #0Ah, r3
  FFF16C67  6606              mov.l   #0, r6
  FFF16C69  7F8F              smovf
  FFF16C6B  2E14              bra.b   loc_FFF16C7F  ; XREF OUT: 0xFFF16C7F:loc_FFF16C7F
loc_FFF16C6D:
  ; XREF IN: 0xFFF16C47(Code_Near_Jump)
  FFF16C6D  EF81              mov.l   r8, r1
  FFF16C6F  FB223E060000      mov.l   #byte_63E, r2  ; XREF OUT: 0x0000063E:byte_63E
  FFF16C75  66A3              mov.l   #0Ah, r3
  FFF16C77  7F8F              smovf
  FFF16C79  F9A40500          mov.b   #0, 5[r10]
loc_FFF16C7D:
  ; XREF IN: 0xFFF16C14(Code_Near_Jump)
  FFF16C7D  6626              mov.l   #2, r6
loc_FFF16C7F:
  ; XREF IN: 0xFFF16C5B(Code_Near_Jump), 0xFFF16C6B(Code_Near_Jump)
  FFF16C7F  EF61              mov.l   r6, r1
  FFF16C81  3F6A05            rtsd    #14h, r6-r10
