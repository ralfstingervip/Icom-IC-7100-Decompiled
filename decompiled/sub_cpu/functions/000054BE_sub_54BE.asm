; ============================================================================
; Function: sub_54BE
; Address:  0x000054BE - 0x00005692 (size=468 bytes, chunks=1)
; Callers (1):
;   <- 0x00004DB6 (sub_4D80) [Code_Near_Call]
; Callees (4):
;   -> 0x00004248 (sub_4248) [Code_Near_Call]
;   -> 0x000041EA (sub_41EA) [Code_Near_Call]
;   -> 0x00004462 (sub_4462) [Code_Near_Call]
;   -> 0x00005E8C (sub_5E8C) [Code_Near_Call]
; ============================================================================

sub_54BE:
  ; XREF IN: 0x00004DB6(Code_Near_Call)
  000054BE  01106DF2          stm.l   er2-er3, @-sp
  000054C2  7A0300FFE130      mov.l   #unk_FFE130, er3  ; XREF OUT: 0x00FFE130:unk_FFE130
  000054C8  7A0000FFE142      mov.l   #unk_FFE142, er0  ; XREF OUT: 0x00FFE142:unk_FFE142
  000054CE  5E004248          jsr     sub_4248:24  ; XREF OUT: 0x00004248:sub_4248
  000054D2  0F81              mov.l   er0, er1
  000054D4  6A08E1D8          mov.b   @0xFFFFE1D8:16, r0l  ; XREF OUT: 0xFFFFE1D8
  000054D8  E880              and.b   #0x80, r0l
  000054DA  0C8A              mov.b   r0l, r2l
  000054DC  4608              bne     loc_54E6:8  ; XREF OUT: 0x000054E6:loc_54E6
  000054DE  01006930          mov.l   @er3, er0
  000054E2  1F90              cmp.l   er1, er0
  000054E4  4706              beq     loc_54EC:8  ; XREF OUT: 0x000054EC:loc_54EC
loc_54E6:
  ; XREF IN: 0x000054DC(Code_Near_Jump)
  000054E6  0F90              mov.l   er1, er0
  000054E8  010069B1          mov.l   er1, @er3
loc_54EC:
  ; XREF IN: 0x000054E4(Code_Near_Jump)
  000054EC  0CAA              mov.b   r2l, r2l
  000054EE  460C              bne     loc_54FC:8  ; XREF OUT: 0x000054FC:loc_54FC
  000054F0  6A00E147          mov.b   @0xFFFFE147:16, r0h  ; XREF OUT: 0xFFFFE147
  000054F4  6A08E134          mov.b   @0xFFFFE134:16, r0l  ; XREF OUT: 0xFFFFE134
  000054F8  1C08              cmp.b   r0h, r0l
  000054FA  470C              beq     loc_5508:8  ; XREF OUT: 0x00005508:loc_5508
loc_54FC:
  ; XREF IN: 0x000054EE(Code_Near_Jump)
  000054FC  6A08E147          mov.b   @0xFFFFE147:16, r0l  ; XREF OUT: 0xFFFFE147
  00005500  A80A              cmp.b   #0xA, r0l
  00005502  4204              bhi     loc_5508:8  ; XREF OUT: 0x00005508:loc_5508
  00005504  6A88E134          mov.b   r0l, @0xFFFFE134:16  ; XREF OUT: 0xFFFFE134
loc_5508:
  ; XREF IN: 0x000054FA(Code_Near_Jump), 0x00005502(Code_Near_Jump)
  00005508  6A09E148          mov.b   @0xFFFFE148:16, r1l  ; XREF OUT: 0xFFFFE148
  0000550C  0C90              mov.b   r1l, r0h
  0000550E  1140              shlr.b  #2, r0h
  00005510  1140              shlr.b  #2, r0h
  00005512  A003              cmp.b   #3, r0h
  00005514  4410              bcc     loc_5526:8  ; XREF OUT: 0x00005526:loc_5526
  00005516  0CAA              mov.b   r2l, r2l
  00005518  4608              bne     loc_5522:8  ; XREF OUT: 0x00005522:loc_5522
  0000551A  6A08E135          mov.b   @0xFFFFE135:16, r0l  ; XREF OUT: 0xFFFFE135
  0000551E  1C08              cmp.b   r0h, r0l
  00005520  4704              beq     loc_5526:8  ; XREF OUT: 0x00005526:loc_5526
loc_5522:
  ; XREF IN: 0x00005518(Code_Near_Jump)
  00005522  6A80E135          mov.b   r0h, @0xFFFFE135:16  ; XREF OUT: 0xFFFFE135
loc_5526:
  ; XREF IN: 0x00005514(Code_Near_Jump), 0x00005520(Code_Near_Jump)
  00005526  E90F              and.b   #0xF, r1l
  00005528  A903              cmp.b   #3, r1l
  0000552A  4410              bcc     loc_553C:8  ; XREF OUT: 0x0000553C:loc_553C
  0000552C  0CAA              mov.b   r2l, r2l
  0000552E  4608              bne     loc_5538:8  ; XREF OUT: 0x00005538:loc_5538
  00005530  6A00E136          mov.b   @0xFFFFE136:16, r0h  ; XREF OUT: 0xFFFFE136
  00005534  1C90              cmp.b   r1l, r0h
  00005536  4704              beq     loc_553C:8  ; XREF OUT: 0x0000553C:loc_553C
loc_5538:
  ; XREF IN: 0x0000552E(Code_Near_Jump)
  00005538  6A89E136          mov.b   r1l, @0xFFFFE136:16  ; XREF OUT: 0xFFFFE136
loc_553C:
  ; XREF IN: 0x0000552A(Code_Near_Jump), 0x00005536(Code_Near_Jump)
  0000553C  7A0000FFE149      mov.l   #unk_FFE149, er0  ; XREF OUT: 0x00FFE149:unk_FFE149
  00005542  5E0041EA          jsr     sub_41EA:24  ; XREF OUT: 0x000041EA:sub_41EA
  00005546  0D08              mov.w   r0, e0
  00005548  6A08E1D8          mov.b   @0xFFFFE1D8:16, r0l  ; XREF OUT: 0xFFFFE1D8
  0000554C  E880              and.b   #0x80, r0l
  0000554E  0C89              mov.b   r0l, r1l
  00005550  4608              bne     loc_555A:8  ; XREF OUT: 0x0000555A:loc_555A
  00005552  6B00E138          mov.w   @0xFFFFE138:16, r0  ; XREF OUT: 0xFFFFE138
  00005556  1D80              cmp.w   e0, r0
  00005558  471C              beq     loc_5576:8  ; XREF OUT: 0x00005576:loc_5576
loc_555A:
  ; XREF IN: 0x00005550(Code_Near_Jump)
  0000555A  7928012C          cmp.w   #0x12C, e0
  0000555E  450E              bcs     loc_556E:8  ; XREF OUT: 0x0000556E:loc_556E
  00005560  79280384          cmp.w   #0x384, e0
  00005564  4208              bhi     loc_556E:8  ; XREF OUT: 0x0000556E:loc_556E
  00005566  0D80              mov.w   e0, r0
  00005568  6B88E138          mov.w   e0, @0xFFFFE138:16  ; XREF OUT: 0xFFFFE138
  0000556C  4008              bra     loc_5576:8  ; XREF OUT: 0x00005576:loc_5576
loc_556E:
  ; XREF IN: 0x0000555E(Code_Near_Jump), 0x00005564(Code_Near_Jump)
  0000556E  79000258          mov.w   #0x258, r0
  00005572  6B80E138          mov.w   r0, @0xFFFFE138:16  ; XREF OUT: 0xFFFFE138
loc_5576:
  ; XREF IN: 0x00005558(Code_Near_Jump), 0x0000556C(Code_Near_Jump)
  00005576  6A08E14B          mov.b   @0xFFFFE14B:16, r0l  ; XREF OUT: 0xFFFFE14B
  0000557A  E80F              and.b   #0xF, r0l
  0000557C  0C99              mov.b   r1l, r1l
  0000557E  4608              bne     loc_5588:8  ; XREF OUT: 0x00005588:loc_5588
  00005580  6A00E13A          mov.b   @0xFFFFE13A:16, r0h  ; XREF OUT: 0xFFFFE13A
  00005584  1C80              cmp.b   r0l, r0h
  00005586  4704              beq     loc_558C:8  ; XREF OUT: 0x0000558C:loc_558C
loc_5588:
  ; XREF IN: 0x0000557E(Code_Near_Jump)
  00005588  6A88E13A          mov.b   r0l, @0xFFFFE13A:16  ; XREF OUT: 0xFFFFE13A
loc_558C:
  ; XREF IN: 0x00005586(Code_Near_Jump)
  0000558C  7A0000FFE14C      mov.l   #unk_FFE14C, er0  ; XREF OUT: 0x00FFE14C:unk_FFE14C
  00005592  5E0041EA          jsr     sub_41EA:24  ; XREF OUT: 0x000041EA:sub_41EA
  00005596  0D08              mov.w   r0, e0
  00005598  6A08E14B          mov.b   @0xFFFFE14B:16, r0l  ; XREF OUT: 0xFFFFE14B
  0000559C  1148              shlr.b  #2, r0l
  0000559E  1148              shlr.b  #2, r0l
  000055A0  79010001          mov.w   #1, r1
  000055A4  0C88              mov.b   r0l, r0l
  000055A6  4704              beq     loc_55AC:8  ; XREF OUT: 0x000055AC:loc_55AC
  000055A8  7901FFFF          mov.w   #0xFFFF, r1
loc_55AC:
  ; XREF IN: 0x000055A6(Code_Near_Jump)
  000055AC  0D80              mov.w   e0, r0
  000055AE  5210              mulxu.w r1, er0
  000055B0  0D08              mov.w   r0, e0
  000055B2  6A08E1D8          mov.b   @0xFFFFE1D8:16, r0l  ; XREF OUT: 0xFFFFE1D8
  000055B6  E880              and.b   #0x80, r0l
  000055B8  0C89              mov.b   r0l, r1l
  000055BA  4608              bne     loc_55C4:8  ; XREF OUT: 0x000055C4:loc_55C4
  000055BC  6B00E13C          mov.w   @0xFFFFE13C:16, r0  ; XREF OUT: 0xFFFFE13C
  000055C0  1D80              cmp.w   e0, r0
  000055C2  4706              beq     loc_55CA:8  ; XREF OUT: 0x000055CA:loc_55CA
loc_55C4:
  ; XREF IN: 0x000055BA(Code_Near_Jump)
  000055C4  0D80              mov.w   e0, r0
  000055C6  6B88E13C          mov.w   e0, @0xFFFFE13C:16  ; XREF OUT: 0xFFFFE13C
loc_55CA:
  ; XREF IN: 0x000055C2(Code_Near_Jump)
  000055CA  0C99              mov.b   r1l, r1l
  000055CC  460E              bne     loc_55DC:8  ; XREF OUT: 0x000055DC:loc_55DC
  000055CE  6A00E151          mov.b   @0xFFFFE151:16, r0h  ; XREF OUT: 0xFFFFE151
  000055D2  6A10E1417700      bld     #0, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  000055D8  7500              bxor    #0, r0h
  000055DA  440C              bcc     loc_55E8:8  ; XREF OUT: 0x000055E8:loc_55E8
loc_55DC:
  ; XREF IN: 0x000055CC(Code_Near_Jump)
  000055DC  6A00E151          mov.b   @0xFFFFE151:16, r0h  ; XREF OUT: 0xFFFFE151
  000055E0  7700              bld     #0, r0h
  000055E2  6A18E1416700      bst     #0, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
loc_55E8:
  ; XREF IN: 0x000055DA(Code_Near_Jump)
  000055E8  0C99              mov.b   r1l, r1l
  000055EA  460A              bne     loc_55F6:8  ; XREF OUT: 0x000055F6:loc_55F6
  000055EC  6A10E1417710      bld     #1, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  000055F2  7510              bxor    #1, r0h
  000055F4  4408              bcc     loc_55FE:8  ; XREF OUT: 0x000055FE:loc_55FE
loc_55F6:
  ; XREF IN: 0x000055EA(Code_Near_Jump)
  000055F6  7710              bld     #1, r0h
  000055F8  6A18E1416710      bst     #1, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
loc_55FE:
  ; XREF IN: 0x000055F4(Code_Near_Jump)
  000055FE  0C99              mov.b   r1l, r1l
  00005600  460E              bne     loc_5610:8  ; XREF OUT: 0x00005610:loc_5610
  00005602  01006932          mov.l   @er3, er2
  00005606  01006B00E12C      mov.l   @0xFFFFE12C:16, er0  ; XREF OUT: 0xFFFFE12C
  0000560C  1FA0              cmp.l   er2, er0
  0000560E  471C              beq     loc_562C:8  ; XREF OUT: 0x0000562C:loc_562C
loc_5610:
  ; XREF IN: 0x00005600(Code_Near_Jump)
  00005610  01006930          mov.l   @er3, er0
  00005614  01006B80E12C      mov.l   er0, @0xFFFFE12C:16  ; XREF OUT: 0xFFFFE12C
  0000561A  5E004462          jsr     sub_4462:24  ; XREF OUT: 0x00004462:sub_4462
  0000561E  6A88E1D9          mov.b   r0l, @0xFFFFE1D9:16  ; XREF OUT: 0xFFFFE1D9
  00005622  5E005E8C          jsr     sub_5E8C:24  ; XREF OUT: 0x00005E8C:sub_5E8C
  00005626  6A09E1D8          mov.b   @0xFFFFE1D8:16, r1l  ; XREF OUT: 0xFFFFE1D8
  0000562A  E980              and.b   #0x80, r1l
loc_562C:
  ; XREF IN: 0x0000560E(Code_Near_Jump)
  0000562C  1A80              sub.l   er0, er0
  0000562E  6A08E134          mov.b   @0xFFFFE134:16, r0l  ; XREF OUT: 0xFFFFE134
  00005632  0C99              mov.b   r1l, r1l
  00005634  460C              bne     loc_5642:8  ; XREF OUT: 0x00005642:loc_5642
  00005636  01006B2100FFE0FE  mov.l   @dword_FFE0FE:32, er1  ; XREF OUT: 0x00FFE0FE:dword_FFE0FE
  0000563E  1F81              cmp.l   er0, er1
  00005640  470A              beq     loc_564C:8  ; XREF OUT: 0x0000564C:loc_564C
loc_5642:
  ; XREF IN: 0x00005634(Code_Near_Jump)
  00005642  0F81              mov.l   er0, er1
  00005644  01006BA000FFE0FE  mov.l   er0, @dword_FFE0FE:32  ; XREF OUT: 0x00FFE0FE:dword_FFE0FE
loc_564C:
  ; XREF IN: 0x00005640(Code_Near_Jump)
  0000564C  6A08E141          mov.b   @0xFFFFE141:16, r0l  ; XREF OUT: 0xFFFFE141
  00005650  7708              bld     #0, r0l
  00005652  6A18E1D66770      bst     #7, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  00005658  7718              bld     #1, r0l
  0000565A  6A18E1D66760      bst     #6, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  00005660  6A2800FFE12A      mov.b   @dword_FFE12A:32, r0l  ; XREF OUT: 0x00FFE12A:dword_FFE12A
  00005666  4A1C              bpl     loc_5684:8  ; XREF OUT: 0x00005684:loc_5684
  00005668  6A00E1D6          mov.b   @0xFFFFE1D6:16, r0h  ; XREF OUT: 0xFFFFE1D6
  0000566C  4A0C              bpl     loc_567A:8  ; XREF OUT: 0x0000567A:loc_567A
  0000566E  7340              btst    #4, r0h
  00005670  4608              bne     loc_567A:8  ; XREF OUT: 0x0000567A:loc_567A
  00005672  7A2100000009      cmp.l   #9, er1
  00005678  460A              bne     loc_5684:8  ; XREF OUT: 0x00005684:loc_5684
loc_567A:
  ; XREF IN: 0x0000566C(Code_Near_Jump), 0x00005670(Code_Near_Jump)
  0000567A  6A18E1D67050      bset    #5, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  00005680  1888              sub.b   r0l, r0l
  00005682  4002              bra     loc_5686:8  ; XREF OUT: 0x00005686:loc_5686
loc_5684:
  ; XREF IN: 0x00005666(Code_Near_Jump), 0x00005678(Code_Near_Jump)
  00005684  F801              mov.b   #1, r0l
loc_5686:
  ; XREF IN: 0x00005682(Code_Near_Jump)
  00005686  6A18E1D87270      bclr    #7, @0xFFFFE1D8:16  ; XREF OUT: 0xFFFFE1D8
  0000568C  01106D73          ldm.l   @sp+, er2-er3
  00005690  5470              rts
