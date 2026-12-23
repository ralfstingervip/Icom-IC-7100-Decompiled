; ============================================================================
; Function: sub_FFF5EC97
; Address:  0xFFF5EC97 - 0xFFF5ED70 (size=217 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EEB7 (sub_FFF5EE5C) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF64B10 (sub_FFF64B10) [Code_Near_Call]
;   -> 0xFFF64B1E (sub_FFF64B1E) [Code_Near_Call]
;   -> 0xFFF64B09 (sub_FFF64B09) [Code_Near_Call]
;   -> 0xFFF64B17 (sub_FFF64B17) [Code_Near_Call]
;   -> 0xFFF6D89D (sub_FFF6D89D) [Code_Near_Call]
;   -> 0xFFF6D896 (sub_FFF6D896) [Code_Near_Call]
;   -> 0xFFF6EC0C (sub_FFF6EC0C) [Code_Near_Call]
;   -> 0xFFF6EC05 (sub_FFF6EC05) [Code_Near_Call]
;   -> 0xFFF6FE38 (sub_FFF6FE38) [Code_Near_Call]
;   -> 0xFFF6FE31 (sub_FFF6FE31) [Code_Near_Call]
;   -> 0xFFF6FE2A (sub_FFF6FE2A) [Code_Near_Call]
;   -> 0xFFF6142D (sub_FFF6142D) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
; ============================================================================

sub_FFF5EC97:
  ; XREF IN: 0xFFF5EEB7(Code_Near_Call)
  FFF5EC97  6E67              pushm   r6-r7
  FFF5EC99  6040              sub     #4, sp
  FFF5EC9B  FB2225160100      mov.l   #byte_11625, r2  ; XREF OUT: 0x00011625:byte_11625
  FFF5ECA1  5824              movu.b  [r2], r4
  FFF5ECA3  EF17              mov.l   r1, r7
  FFF5ECA5  6606              mov.l   #0, r6
  FFF5ECA7  EF05              mov.l   sp, r5
  FFF5ECA9  6114              cmp     #1, r4
  FFF5ECAB  2132              bne.b   loc_FFF5ECDD  ; XREF OUT: 0xFFF5ECDD:loc_FFF5ECDD
  FFF5ECAD  FB4226160100      mov.l   #byte_11626, r4  ; XREF OUT: 0x00011626:byte_11626
  FFF5ECB3  5845              movu.b  [r4], r5
  FFF5ECB5  6125              cmp     #2, r5
  FFF5ECB7  2016              beq.b   loc_FFF5ECCD  ; XREF OUT: 0xFFF5ECCD:loc_FFF5ECCD
  FFF5ECB9  6105              cmp     #0, r5
  FFF5ECBB  2012              beq.b   loc_FFF5ECCD  ; XREF OUT: 0xFFF5ECCD:loc_FFF5ECCD
  FFF5ECBD  6601              mov.l   #0, r1
  FFF5ECBF  05515E00          bsr.a   sub_FFF64B10  ; XREF OUT: 0xFFF64B10:sub_FFF64B10
  FFF5ECC3  EF16              mov.l   r1, r6
  FFF5ECC5  6601              mov.l   #0, r1
  FFF5ECC7  05575E00          bsr.a   sub_FFF64B1E  ; XREF OUT: 0xFFF64B1E:sub_FFF64B1E
  FFF5ECCB  2E50              bra.b   loc_FFF5ED1B  ; XREF OUT: 0xFFF5ED1B:loc_FFF5ED1B
loc_FFF5ECCD:
  ; XREF IN: 0xFFF5ECB7(Code_Near_Jump), 0xFFF5ECBB(Code_Near_Jump)
  FFF5ECCD  6601              mov.l   #0, r1
  FFF5ECCF  053A5E00          bsr.a   sub_FFF64B09  ; XREF OUT: 0xFFF64B09:sub_FFF64B09
  FFF5ECD3  EF16              mov.l   r1, r6
  FFF5ECD5  6601              mov.l   #0, r1
  FFF5ECD7  05405E00          bsr.a   sub_FFF64B17  ; XREF OUT: 0xFFF64B17:sub_FFF64B17
  FFF5ECDB  2E40              bra.b   loc_FFF5ED1B  ; XREF OUT: 0xFFF5ED1B:loc_FFF5ED1B
loc_FFF5ECDD:
  ; XREF IN: 0xFFF5ECAB(Code_Near_Jump)
  FFF5ECDD  6164              cmp     #6, r4
  FFF5ECDF  210E              bne.b   loc_FFF5ECED  ; XREF OUT: 0xFFF5ECED:loc_FFF5ECED
  FFF5ECE1  05BCEB00          bsr.a   sub_FFF6D89D  ; XREF OUT: 0xFFF6D89D:sub_FFF6D89D
  FFF5ECE5  EF16              mov.l   r1, r6
  FFF5ECE7  05AFEB00          bsr.a   sub_FFF6D896  ; XREF OUT: 0xFFF6D896:sub_FFF6D896
  FFF5ECEB  2E30              bra.b   loc_FFF5ED1B  ; XREF OUT: 0xFFF5ED1B:loc_FFF5ED1B
loc_FFF5ECED:
  ; XREF IN: 0xFFF5ECDF(Code_Near_Jump)
  FFF5ECED  6154              cmp     #5, r4
  FFF5ECEF  210E              bne.b   loc_FFF5ECFD  ; XREF OUT: 0xFFF5ECFD:loc_FFF5ECFD
  FFF5ECF1  051BFF00          bsr.a   sub_FFF6EC0C  ; XREF OUT: 0xFFF6EC0C:sub_FFF6EC0C
  FFF5ECF5  EF16              mov.l   r1, r6
  FFF5ECF7  050EFF00          bsr.a   sub_FFF6EC05  ; XREF OUT: 0xFFF6EC05:sub_FFF6EC05
  FFF5ECFB  2E20              bra.b   loc_FFF5ED1B  ; XREF OUT: 0xFFF5ED1B:loc_FFF5ED1B
loc_FFF5ECFD:
  ; XREF IN: 0xFFF5ECEF(Code_Near_Jump)
  FFF5ECFD  6174              cmp     #7, r4
  FFF5ECFF  210E              bne.b   loc_FFF5ED0D  ; XREF OUT: 0xFFF5ED0D:loc_FFF5ED0D
  FFF5ED01  05371101          bsr.a   sub_FFF6FE38  ; XREF OUT: 0xFFF6FE38:sub_FFF6FE38
  FFF5ED05  EF16              mov.l   r1, r6
  FFF5ED07  052A1101          bsr.a   sub_FFF6FE31  ; XREF OUT: 0xFFF6FE31:sub_FFF6FE31
  FFF5ED0B  2E10              bra.b   loc_FFF5ED1B  ; XREF OUT: 0xFFF5ED1B:loc_FFF5ED1B
loc_FFF5ED0D:
  ; XREF IN: 0xFFF5ECFF(Code_Near_Jump)
  FFF5ED0D  6184              cmp     #8, r4
  FFF5ED0F  210E              bne.b   loc_FFF5ED1D  ; XREF OUT: 0xFFF5ED1D:loc_FFF5ED1D
  FFF5ED11  05271101          bsr.a   sub_FFF6FE38  ; XREF OUT: 0xFFF6FE38:sub_FFF6FE38
  FFF5ED15  EF16              mov.l   r1, r6
  FFF5ED17  05131101          bsr.a   sub_FFF6FE2A  ; XREF OUT: 0xFFF6FE2A:sub_FFF6FE2A
loc_FFF5ED1B:
  ; XREF IN: 0xFFF5ECCB(Code_Near_Jump), 0xFFF5ECDB(Code_Near_Jump), 0xFFF5ECEB(Code_Near_Jump), 0xFFF5ECFB(Code_Near_Jump), 0xFFF5ED0B(Code_Near_Jump)
  FFF5ED1B  EF15              mov.l   r1, r5
loc_FFF5ED1D:
  ; XREF IN: 0xFFF5ED0F(Code_Near_Jump)
  FFF5ED1D  FB320C150000      mov.l   #byte_150C, r3  ; XREF OUT: 0x0000150C:byte_150C
  FFF5ED23  F43A              push.l  [r3]
  FFF5ED25  7EA6              push.l  r6
  FFF5ED27  7EA5              push.l  r5
  FFF5ED29  6040              sub     #4, sp
  FFF5ED2B  FB4226160100      mov.l   #byte_11626, r4  ; XREF OUT: 0x00011626:byte_11626
  FFF5ED31  FB528C140000      mov.l   #byte_148C, r5  ; XREF OUT: 0x0000148C:byte_148C
  FFF5ED37  C44001            mov.b   [r4], 14h+var_13[sp]
  FFF5ED3A  FB2225160100      mov.l   #byte_11625, r2  ; XREF OUT: 0x00011625:byte_11625
  FFF5ED40  EC54              mov.l   [r5], r4
  FFF5ED42  FB5288140000      mov.l   #byte_1488, r5  ; XREF OUT: 0x00001488:byte_1488
  FFF5ED48  C020              mov.b   [r2], 14h+var_14[sp]
  FFF5ED4A  EC53              mov.l   [r5], r3
  FFF5ED4C  FB5284140000      mov.l   #byte_1484, r5  ; XREF OUT: 0x00001484:byte_1484
  FFF5ED52  EC52              mov.l   [r5], r2
  FFF5ED54  EF71              mov.l   r7, r1
  FFF5ED56  39D726            bsr.w   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF5ED59  710010            add     #10h, sp, sp
  FFF5ED5C  754244            mov.l   #44h, r2 ; 'D'
  FFF5ED5F  39FFE1            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5ED62  EF71              mov.l   r7, r1
  FFF5ED64  39A126            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5ED67  754244            mov.l   #44h, r2 ; 'D'
  FFF5ED6A  39F4E1            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5ED6D  3F6703            rtsd    #0Ch, r6-r7
