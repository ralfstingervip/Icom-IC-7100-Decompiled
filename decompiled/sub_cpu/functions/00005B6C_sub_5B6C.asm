; ============================================================================
; Function: sub_5B6C
; Address:  0x00005B6C - 0x00005BD6 (size=106 bytes, chunks=1)
; Callers (2):
;   <- 0x00004D9C (sub_4D80) [Code_Near_Call]
;   <- 0x00005C48 (sub_5BE2) [Code_Near_Call]
; ============================================================================

sub_5B6C:
  ; XREF IN: 0x00004D9C(Code_Near_Call), 0x00005C48(Code_Near_Call)
  00005B6C  6DF2              push.w  r2
  00005B6E  1811              sub.b   r1h, r1h
  00005B70  6A0AE2AA          mov.b   @0xFFFFE2AA:16, r2l  ; XREF OUT: 0xFFFFE2AA
  00005B74  4734              beq     loc_5BAA:8  ; XREF OUT: 0x00005BAA:loc_5BAA
  00005B76  6A2800FFE12A      mov.b   @dword_FFE12A:32, r0l  ; XREF OUT: 0x00FFE12A:dword_FFE12A
  00005B7C  4A2C              bpl     loc_5BAA:8  ; XREF OUT: 0x00005BAA:loc_5BAA
  00005B7E  7031              bset    #3, r1h
  00005B80  1A80              sub.l   er0, er0
  00005B82  6A08E1D9          mov.b   @0xFFFFE1D9:16, r0l  ; XREF OUT: 0xFFFFE1D9
  00005B86  1070              shll.l  #2, er0
  00005B88  1030              shll.l  er0
  00005B8A  7A10000061EC      add.l   #0x61EC, er0
  00005B90  6E090007          mov.b   @(7:16,er0), r1l
  00005B94  4604              bne     loc_5B9A:8  ; XREF OUT: 0x00005B9A:loc_5B9A
  00005B96  7051              bset    #5, r1h
  00005B98  4010              bra     loc_5BAA:8  ; XREF OUT: 0x00005BAA:loc_5BAA
loc_5B9A:
  ; XREF IN: 0x00005B94(Code_Near_Jump)
  00005B9A  0C98              mov.b   r1l, r0l
  00005B9C  A801              cmp.b   #1, r0l
  00005B9E  4604              bne     loc_5BA4:8  ; XREF OUT: 0x00005BA4:loc_5BA4
  00005BA0  7061              bset    #6, r1h
  00005BA2  4006              bra     loc_5BAA:8  ; XREF OUT: 0x00005BAA:loc_5BAA
loc_5BA4:
  ; XREF IN: 0x00005B9E(Code_Near_Jump)
  00005BA4  A802              cmp.b   #2, r0l
  00005BA6  4602              bne     loc_5BAA:8  ; XREF OUT: 0x00005BAA:loc_5BAA
  00005BA8  7071              bset    #7, r1h
loc_5BAA:
  ; XREF IN: 0x00005B74(Code_Near_Jump), 0x00005B7C(Code_Near_Jump), 0x00005B98(Code_Near_Jump), 0x00005BA2(Code_Near_Jump), 0x00005BA6(Code_Near_Jump)
  00005BAA  6A08E2B2          mov.b   @0xFFFFE2B2:16, r0l  ; XREF OUT: 0xFFFFE2B2
  00005BAE  1C18              cmp.b   r1h, r0l
  00005BB0  4720              beq     loc_5BD2:8  ; XREF OUT: 0x00005BD2:loc_5BD2
  00005BB2  18AA              sub.b   r2l, r2l
  00005BB4  7731              bld     #3, r1h
  00005BB6  7FE06730          bst     #3, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00005BBA  7751              bld     #5, r1h
  00005BBC  7FE06750          bst     #5, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00005BC0  7761              bld     #6, r1h
  00005BC2  7FE06760          bst     #6, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00005BC6  7771              bld     #7, r1h
  00005BC8  670A              bst     #0, r2l
  00005BCA  7FE06770          bst     #7, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00005BCE  6A81E2B2          mov.b   r1h, @0xFFFFE2B2:16  ; XREF OUT: 0xFFFFE2B2
loc_5BD2:
  ; XREF IN: 0x00005BB0(Code_Near_Jump)
  00005BD2  6D72              pop.w   r2
  00005BD4  5470              rts
