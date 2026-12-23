; ============================================================================
; Function: sub_FFF18649
; Address:  0xFFF18649 - 0xFFF1871B (size=210 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF126A3 (sub_FFF1268F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
; ============================================================================

sub_FFF18649:
  ; XREF IN: 0xFFF126A3(Code_Near_Call)
  FFF18649  7EA6              push.l  r6
  FFF1864B  6080              sub     #8, sp
  FFF1864D  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF18653  6603              mov.l   #0, r3
  FFF18655  F457              btst    #7, [r5].b
  FFF18657  200D              beq.b   loc_FFF18664  ; XREF OUT: 0xFFF18664:loc_FFF18664
  FFF18659  FB5280DA0000      mov.l   #byte_DA80, r5  ; XREF OUT: 0x0000DA80:byte_DA80
  FFF1865F  F454              btst    #4, [r5].b
  FFF18661  3B8400            bne.w   loc_FFF186E5  ; XREF OUT: 0xFFF186E5:loc_FFF186E5
loc_FFF18664:
  ; XREF IN: 0xFFF18657(Code_Near_Jump)
  FFF18664  FB32EAD50000      mov.l   #byte_D5EA, r3  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1866A  B3BC              movu.b  0Fh[r3], r4
  FFF1866C  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF18672  64F4              and     #0Fh, r4
  FFF18674  F05C              bclr    #4, [r5].b
  FFF18676  FB226882F9FF      mov.l   #unk_FFF98268, r2  ; XREF OUT: 0xFFF98268:unk_FFF98268
  FFF1867C  6334              mul     #3, r4
  FFF1867E  B3B9              movu.b  0Fh[r3], r1
  FFF18680  4B42              add     r4, r2
  FFF18682  F52702            btst    #7, 2[r2].b
  FFF18685  FCDB52            scgeu.l r5
  FFF18688  64F1              and     #0Fh, r1
  FFF1868A  EF56              mov.l   r5, r6
  FFF1868C  05325EFF          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF18690  6605              mov.l   #0, r5
  FFF18692  6101              cmp     #0, r1
  FFF18694  200E              beq.b   loc_FFF186A2  ; XREF OUT: 0xFFF186A2:loc_FFF186A2
  FFF18696  FB32EAD50000      mov.l   #byte_D5EA, r3  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1869C  F53710            btst    #7, 10h[r3].b
  FFF1869F  FCDB52            scgeu.l r5
loc_FFF186A2:
  ; XREF IN: 0xFFF18694(Code_Near_Jump)
  FFF186A2  6106              cmp     #0, r6
  FFF186A4  210C              bne.b   loc_FFF186B0  ; XREF OUT: 0xFFF186B0:loc_FFF186B0
  FFF186A6  FB5286AEF9FF      mov.l   #unk_FFF9AE86, r5  ; XREF OUT: 0xFFF9AE86:unk_FFF9AE86
  FFF186AC  C050              mov.b   [r5], 8+var_8[sp]
  FFF186AE  2E15              bra.b   loc_FFF186C3  ; XREF OUT: 0xFFF186C3:loc_FFF186C3
loc_FFF186B0:
  ; XREF IN: 0xFFF186A4(Code_Near_Jump)
  FFF186B0  FB321AC30000      mov.l   #byte_C31A, r3  ; XREF OUT: 0x0000C31A:byte_C31A
  FFF186B6  FEC535            movu.b  [r5, r3], r5
  FFF186B9  FB4282AEF9FF      mov.l   #unk_FFF9AE82, r4  ; XREF OUT: 0xFFF9AE82:unk_FFF9AE82
  FFF186BF  4B54              add     r5, r4
  FFF186C1  C040              mov.b   [r4], 8+var_8[sp]
loc_FFF186C3:
  ; XREF IN: 0xFFF186AE(Code_Near_Jump)
  FFF186C3  FB32E0DA0000      mov.l   #byte_DAE0, r3  ; XREF OUT: 0x0000DAE0:byte_DAE0
  FFF186C9  5834              movu.b  [r3], r4
  FFF186CB  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF186D1  E40001            mov.l   8+var_8[sp], 8+var_4[sp]
  FFF186D4  F15E01            bclr    #6, 1[r5].b
  FFF186D7  6104              cmp     #0, r4
  FFF186D9  203C              beq.b   loc_FFF18715  ; XREF OUT: 0xFFF18715:loc_FFF18715
  FFF186DB  F50504            btst    #5, 8+var_4[sp].b
  FFF186DE  FCFD5201          bmgeu   #7, 1[r5].b
  FFF186E2  3F6603            rtsd    #0Ch, r6-r6
loc_FFF186E5:
  ; XREF IN: 0xFFF18661(Code_Near_Jump)
  FFF186E5  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF186EB  B04D              movu.b  1[r4], r5
  FFF186ED  64F5              and     #0Fh, r5
  FFF186EF  6175              cmp     #7, r5
  FFF186F1  2110              bne.b   loc_FFF18701  ; XREF OUT: 0xFFF18701:loc_FFF18701
  FFF186F3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF186F9  594572            movu.b  72h[r4], r5
  FFF186FC  6105              cmp     #0, r5
  FFF186FE  13                beq.s   loc_FFF18701  ; XREF OUT: 0xFFF18701:loc_FFF18701
  FFF186FF  6613              mov.l   #1, r3
loc_FFF18701:
  ; XREF IN: 0xFFF186F1(Code_Near_Jump), 0xFFF186FE(Code_Near_Jump)
  FFF18701  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF18707  7C03              btst    #0, r3
  FFF18709  FCF052            bmgeu   #4, [r5].b
  FFF1870C  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF18712  F15601            bset    #6, 1[r5].b
loc_FFF18715:
  ; XREF IN: 0xFFF186D9(Code_Near_Jump)
  FFF18715  F15F01            bclr    #7, 1[r5].b
  FFF18718  3F6603            rtsd    #0Ch, r6-r6
