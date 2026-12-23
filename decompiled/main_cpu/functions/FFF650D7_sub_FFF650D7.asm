; ============================================================================
; Function: sub_FFF650D7
; Address:  0xFFF650D7 - 0xFFF65155 (size=126 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5E9B0 (sub_FFF5E95A) [Code_Near_Call]
;   <- 0xFFF694A2 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6960B (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69FFF (sub_FFF69FD6) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF64E63 (sub_FFF64E63) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F19C: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF650D7:
  ; XREF IN: 0xFFF5E9B0(Code_Near_Call), 0xFFF694A2(Code_Near_Call), 0xFFF6960B(Code_Near_Call), 0xFFF69FFF(Code_Near_Call)
  FFF650D7  6E69              pushm   r6-r9
  FFF650D9  7100A4            add     #-5Ch, sp, sp
  FFF650DC  EF18              mov.l   r1, r8
  FFF650DE  EF01              mov.l   sp, r1
  FFF650E0  FB229CF1F9FF      mov.l   #aCIc7100Voice_0, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F19C:aCIc7100Voice_0
  FFF650E6  754311            mov.l   #11h, r3
  FFF650E9  6607              mov.l   #0, r7
  FFF650EB  7F87              smovu
  FFF650ED  710140            add     #5Ch+var_1C, sp, r1
  FFF650F0  05BA1400          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF650F4  FB52A7160100      mov.l   #byte_116A7, r5  ; XREF OUT: 0x000116A7:byte_116A7
  FFF650FA  5853              movu.b  [r5], r3
  FFF650FC  710240            add     #5Ch+var_1C, sp, r2
  FFF650FF  710148            add     #5Ch+var_14, sp, r1
  FFF65102  FB96FF            mov.l   #-1, r9
  FFF65105  395EFD            bsr.w   sub_FFF64E63  ; XREF OUT: 0xFFF64E63:sub_FFF64E63
  FFF65108  EF01              mov.l   sp, r1
  FFF6510A  EF72              mov.l   r7, r2
  FFF6510C  EF93              mov.l   r9, r3
  FFF6510E  7F80              suntil.b
  FFF65110  710248            add     #5Ch+var_14, sp, r2
  FFF65113  6011              sub     #1, r1
  FFF65115  7F87              smovu
  FFF65117  EF81              mov.l   r8, r1
  FFF65119  EF72              mov.l   r7, r2
  FFF6511B  EF93              mov.l   r9, r3
  FFF6511D  7F80              suntil.b
  FFF6511F  FB66FE            mov.l   #-2, r6
  FFF65122  4336              sub     r3, r6
  FFF65124  EF01              mov.l   sp, r1
  FFF65126  EF72              mov.l   r7, r2
  FFF65128  EF93              mov.l   r9, r3
  FFF6512A  7F80              suntil.b
  FFF6512C  FB46FE            mov.l   #-2, r4
  FFF6512F  4334              sub     r3, r4
  FFF65131  4746              cmp     r4, r6
  FFF65133  211D              bne.b   loc_FFF65150  ; XREF OUT: 0xFFF65150:loc_FFF65150
  FFF65135  EF81              mov.l   r8, r1
  FFF65137  6602              mov.l   #0, r2
  FFF65139  EF93              mov.l   r9, r3
  FFF6513B  7F80              suntil.b
  FFF6513D  FB46FE            mov.l   #-2, r4
  FFF65140  FF0334            sub     r3, r4, r3
  FFF65143  EF02              mov.l   sp, r2
  FFF65145  EF81              mov.l   r8, r1
  FFF65147  05B46401          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF6514B  6101              cmp     #0, r1
  FFF6514D  1B                bne.s   loc_FFF65150  ; XREF OUT: 0xFFF65150:loc_FFF65150
  FFF6514E  6617              mov.l   #1, r7
loc_FFF65150:
  ; XREF IN: 0xFFF65133(Code_Near_Jump), 0xFFF6514D(Code_Near_Jump)
  FFF65150  EF71              mov.l   r7, r1
  FFF65152  3F691B            rtsd    #6Ch, r6-r9
