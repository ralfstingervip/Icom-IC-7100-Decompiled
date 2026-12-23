; ============================================================================
; Function: sub_455C
; Address:  0x0000455C - 0x00004648 (size=236 bytes, chunks=1)
; Callers (2):
;   <- 0x000042A0 (sub_4272) [Code_Near_Call]
;   <- 0x00004AFC (sub_4AF0) [Code_Near_Call]
; Callees (1):
;   -> 0x00004982 (sub_4982) [Code_Near_Call]
; ============================================================================

sub_455C:
  ; XREF IN: 0x000042A0(Code_Near_Call), 0x00004AFC(Code_Near_Call)
  0000455C  01106DF2          stm.l   er2-er3, @-sp
  00004560  01206DF4          stm.l   er4-er6, @-sp
  00004564  7A0600FFE26A      mov.l   #unk_FFE26A, er6  ; XREF OUT: 0x00FFE26A:unk_FFE26A
loc_456A:
  ; XREF IN: 0x0000456E(Code_Near_Jump)
  0000456A  6E68001B          mov.b   @(0x1B:16,er6), r0l
  0000456E  46FA              bne     loc_456A:8  ; XREF OUT: 0x0000456A:loc_456A
  00004570  7A0000FF055D      mov.l   #0xFF055D, er0
  00004576  7A0300FFEF68      mov.l   #dword_FFEF68, er3  ; XREF OUT: 0x00FFEF68:dword_FFEF68
  0000457C  010069B0          mov.l   er0, @er3  ; XREF OUT: 0x00FFEF68:dword_FFEF68
  00004580  F820              mov.b   #0x20, r0l ; ' '
  00004582  68B8              mov.b   r0l, @er3  ; XREF OUT: 0x00FFEF68:dword_FFEF68
  00004584  0FE5              mov.l   er6, er5
  00004586  01006FB50004      mov.l   er5, @(4:16,er3)
  0000458C  1888              sub.b   r0l, r0l
  0000458E  6EB80004          mov.b   r0l, @(4:16,er3)
  00004592  79000015          mov.w   #0x15, r0
  00004596  6FB00008          mov.w   r0, @(8:16,er3)
  0000459A  1888              sub.b   r0l, r0l
  0000459C  6FB0000A          mov.w   r0, @(0xA:16,er3)
  000045A0  F880              mov.b   #0x80, r0l
  000045A2  7A0400FF0536      mov.l   #byte_FF0536, er4  ; XREF OUT: 0x00FF0536:byte_FF0536
  000045A8  68C8              mov.b   r0l, @er4  ; XREF OUT: 0x00FF0536:byte_FF0536
  000045AA  F801              mov.b   #1, r0l
  000045AC  6EE8001B          mov.b   r0l, @(0x1B:16,er6)
  000045B0  7A0200FF0001      mov.l   #dword_FF0001, er2  ; XREF OUT: 0x00FF0001:dword_FF0001
  000045B6  7D207060          bset    #6, @er2  ; XREF OUT: 0x00FF0001:dword_FF0001
  000045BA  7A0100FF055A      mov.l   #dword_FF055A, er1  ; XREF OUT: 0x00FF055A:dword_FF055A
  000045C0  7D107060          bset    #6, @er1  ; XREF OUT: 0x00FF055A:dword_FF055A
  000045C4  7D107040          bset    #4, @er1  ; XREF OUT: 0x00FF055A:dword_FF055A
  000045C8  7FEA7250          bclr    #5, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
loc_45CC:
  ; XREF IN: 0x000045D8(Code_Near_Jump)
  000045CC  28E0              mov.b   @0xFFFFFFE0:8, r0l  ; XREF OUT: 0xFFFFFFE0
  000045CE  7718              bld     #1, r0l
  000045D0  4508              bcs     loc_45DA:8  ; XREF OUT: 0x000045DA:loc_45DA
  000045D2  6E68001B          mov.b   @(0x1B:16,er6), r0l
  000045D6  A803              cmp.b   #3, r0l
  000045D8  46F2              bne     loc_45CC:8  ; XREF OUT: 0x000045CC:loc_45CC
loc_45DA:
  ; XREF IN: 0x000045D0(Code_Near_Jump)
  000045DA  7FEA7050          bset    #5, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
  000045DE  7D107240          bclr    #4, @er1
  000045E2  7D207260          bclr    #6, @er2
  000045E6  6848              mov.b   @er4, r0l
  000045E8  4704              beq     loc_45EE:8  ; XREF OUT: 0x000045EE:loc_45EE
  000045EA  1888              sub.b   r0l, r0l
  000045EC  68C8              mov.b   r0l, @er4
loc_45EE:
  ; XREF IN: 0x000045E8(Code_Near_Jump)
  000045EE  F115              mov.b   #0x15, r1h
  000045F0  6F300008          mov.w   @(8:16,er3), r0
  000045F4  1881              sub.b   r0l, r1h
  000045F6  6A81E284          mov.b   r1h, @0xFFFFE284:16  ; XREF OUT: 0xFFFFE284
  000045FA  6A08E284          mov.b   @0xFFFFE284:16, r0l  ; XREF OUT: 0xFFFFE284
  000045FE  A803              cmp.b   #3, r0l
  00004600  4532              bcs     loc_4634:8  ; XREF OUT: 0x00004634:loc_4634
  00004602  6A08E26A          mov.b   @0xFFFFE26A:16, r0l  ; XREF OUT: 0xFFFFE26A
  00004606  A8FB              cmp.b   #0xFB, r0l
  00004608  4708              beq     loc_4612:8  ; XREF OUT: 0x00004612:loc_4612
  0000460A  6A08E26A          mov.b   @0xFFFFE26A:16, r0l  ; XREF OUT: 0xFFFFE26A
  0000460E  A8FC              cmp.b   #0xFC, r0l
  00004610  4622              bne     loc_4634:8  ; XREF OUT: 0x00004634:loc_4634
loc_4612:
  ; XREF IN: 0x00004608(Code_Near_Jump)
  00004612  6A08E284          mov.b   @0xFFFFE284:16, r0l  ; XREF OUT: 0xFFFFE284
  00004616  1750              extu.w  r0
  00004618  1B50              dec.w   #1, r0
  0000461A  17F0              exts.l  er0
  0000461C  0AD0              add.l   er5, er0
  0000461E  6809              mov.b   @er0, r1l
  00004620  A9FE              cmp.b   #0xFE, r1l
  00004622  4610              bne     loc_4634:8  ; XREF OUT: 0x00004634:loc_4634
  00004624  6E68001B          mov.b   @(0x1B:16,er6), r0l
  00004628  A803              cmp.b   #3, r0l
  0000462A  4708              beq     loc_4634:8  ; XREF OUT: 0x00004634:loc_4634
  0000462C  5E004982          jsr     sub_4982:24  ; XREF OUT: 0x00004982:sub_4982
  00004630  0C80              mov.b   r0l, r0h
  00004632  4002              bra     loc_4636:8  ; XREF OUT: 0x00004636:loc_4636
loc_4634:
  ; XREF IN: 0x00004600(Code_Near_Jump), 0x00004610(Code_Near_Jump), 0x00004622(Code_Near_Jump), 0x0000462A(Code_Near_Jump)
  00004634  F001              mov.b   #1, r0h
loc_4636:
  ; XREF IN: 0x00004632(Code_Near_Jump)
  00004636  1888              sub.b   r0l, r0l
  00004638  6EE8001B          mov.b   r0l, @(0x1B:16,er6)
  0000463C  0C08              mov.b   r0h, r0l
  0000463E  01206D76          ldm.l   @sp+, er4-er6
  00004642  01106D73          ldm.l   @sp+, er2-er3
  00004646  5470              rts
