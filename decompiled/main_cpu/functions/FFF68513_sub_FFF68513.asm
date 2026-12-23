; ============================================================================
; Function: sub_FFF68513
; Address:  0xFFF68513 - 0xFFF68587 (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66B00 (sub_FFF66AF0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1391E (sub_FFF1391E) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF36DF5 (sub_FFF36DF5) [Code_Near_Call]
; ============================================================================

sub_FFF68513:
  ; XREF IN: 0xFFF66B00(Code_Near_Call)
  FFF68513  6E68              pushm   r6-r8
  FFF68515  0509B4FA          bsr.a   sub_FFF1391E  ; XREF OUT: 0xFFF1391E:sub_FFF1391E
  FFF68519  EF16              mov.l   r1, r6
  FFF6851B  05BBE8FC          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF6851F  EF18              mov.l   r1, r8
  FFF68521  6601              mov.l   #0, r1
  FFF68523  0507B3FD          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF68527  FBF2341C0100      mov.l   #byte_11C34, r15  ; XREF OUT: 0x00011C34:byte_11C34
  FFF6852D  58F4              movu.b  [r15], r4
  FFF6852F  EF17              mov.l   r1, r7
  FFF68531  7554FF            cmp     #-1, r4
  FFF68534  203C              beq.b   loc_FFF68570  ; XREF OUT: 0xFFF68570:loc_FFF68570
  FFF68536  FB22351C0100      mov.l   #byte_11C35, r2  ; XREF OUT: 0x00011C35:byte_11C35
  FFF6853C  5823              movu.b  [r2], r3
  FFF6853E  7553FF            cmp     #-1, r3
  FFF68541  202F              beq.b   loc_FFF68570  ; XREF OUT: 0xFFF68570:loc_FFF68570
  FFF68543  6104              cmp     #0, r4
  FFF68545  14                beq.s   loc_FFF68549  ; XREF OUT: 0xFFF68549:loc_FFF68549
  FFF68546  6108              cmp     #0, r8
  FFF68548  11                beq.s   loc_FFF68551  ; XREF OUT: 0xFFF68551:loc_FFF68551
loc_FFF68549:
  ; XREF IN: 0xFFF68545(Code_Near_Jump)
  FFF68549  6103              cmp     #0, r3
  FFF6854B  2013              beq.b   loc_FFF6855E  ; XREF OUT: 0xFFF6855E:loc_FFF6855E
  FFF6854D  6107              cmp     #0, r7
  FFF6854F  210F              bne.b   loc_FFF6855E  ; XREF OUT: 0xFFF6855E:loc_FFF6855E
loc_FFF68551:
  ; XREF IN: 0xFFF68548(Code_Near_Jump)
  FFF68551  FB4214DA0000      mov.l   #byte_DA14, r4  ; XREF OUT: 0x0000DA14:byte_DA14
  FFF68557  F84414            mov.b   #14h, [r4]
  FFF6855A  6606              mov.l   #0, r6
  FFF6855C  2E16              bra.b   loc_FFF68572  ; XREF OUT: 0xFFF68572:loc_FFF68572
loc_FFF6855E:
  ; XREF IN: 0xFFF6854B(Code_Near_Jump), 0xFFF6854F(Code_Near_Jump)
  FFF6855E  FB4214DA0000      mov.l   #byte_DA14, r4  ; XREF OUT: 0x0000DA14:byte_DA14
  FFF68564  5845              movu.b  [r4], r5
  FFF68566  6105              cmp     #0, r5
  FFF68568  18                bne.s   loc_FFF68570  ; XREF OUT: 0xFFF68570:loc_FFF68570
  FFF68569  058CE8FC          bsr.a   sub_FFF36DF5  ; XREF OUT: 0xFFF36DF5:sub_FFF36DF5
  FFF6856D  6101              cmp     #0, r1
  FFF6856F  13                beq.s   loc_FFF68572  ; XREF OUT: 0xFFF68572:loc_FFF68572
loc_FFF68570:
  ; XREF IN: 0xFFF68534(Code_Near_Jump), 0xFFF68541(Code_Near_Jump), 0xFFF68568(Code_Near_Jump)
  FFF68570  6606              mov.l   #0, r6
loc_FFF68572:
  ; XREF IN: 0xFFF6855C(Code_Near_Jump), 0xFFF6856F(Code_Near_Jump)
  FFF68572  FBF2341C0100      mov.l   #byte_11C34, r15  ; XREF OUT: 0x00011C34:byte_11C34
  FFF68578  FB22351C0100      mov.l   #byte_11C35, r2  ; XREF OUT: 0x00011C35:byte_11C35
  FFF6857E  C3F8              mov.b   r8, [r15]
  FFF68580  C327              mov.b   r7, [r2]
  FFF68582  EF61              mov.l   r6, r1
  FFF68584  3F6803            rtsd    #0Ch, r6-r8
