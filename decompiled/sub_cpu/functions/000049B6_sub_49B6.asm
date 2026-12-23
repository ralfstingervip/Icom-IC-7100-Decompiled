; ============================================================================
; Function: sub_49B6
; Address:  0x000049B6 - 0x00004A4C (size=150 bytes, chunks=1)
; Callers (2):
;   <- 0x0000594A (sub_5738) [Code_Near_Call]
;   <- 0x00005B2E (sub_5A8E) [Code_Near_Call]
; ============================================================================

sub_49B6:
  ; XREF IN: 0x0000594A(Code_Near_Call), 0x00005B2E(Code_Near_Call)
  000049B6  6DF2              push.w  r2
  000049B8  1B87              subs    #2, sp
  000049BA  0C9A              mov.b   r1l, r2l
  000049BC  1822              sub.b   r2h, r2h
  000049BE  6A09E1D5          mov.b   @0xFFFFE1D5:16, r1l  ; XREF OUT: 0xFFFFE1D5
  000049C2  5860007E          bne     loc_4A44:16  ; XREF OUT: 0x00004A44:loc_4A44
  000049C6  21E1              mov.b   @0xFFFFFFE1:8, r1h  ; XREF OUT: 0xFFFFFFE1
  000049C8  7761              bld     #6, r1h
  000049CA  58400076          bcc     loc_4A44:16  ; XREF OUT: 0x00004A44:loc_4A44
  000049CE  7A0100FFEF74      mov.l   #dword_FFEF74, er1  ; XREF OUT: 0x00FFEF74:dword_FFEF74
  000049D4  01006990          mov.l   er0, @er1  ; XREF OUT: 0x00FFEF74:dword_FFEF74
  000049D8  F880              mov.b   #0x80, r0l
  000049DA  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FFEF74:dword_FFEF74
  000049DC  7A0000FF055B      mov.l   #0xFF055B, er0
  000049E2  01006F900004      mov.l   er0, @(4:16,er1)
  000049E8  1888              sub.b   r0l, r0l
  000049EA  6E980004          mov.b   r0l, @(4:16,er1)
  000049EE  0CA8              mov.b   r2l, r0l
  000049F0  1750              extu.w  r0
  000049F2  6F900008          mov.w   r0, @(8:16,er1)
  000049F6  1900              sub.w   r0, r0
  000049F8  6F90000A          mov.w   r0, @(0xA:16,er1)
  000049FC  F840              mov.b   #0x40, r0l ; '@'
  000049FE  7A0100FF0536      mov.l   #byte_FF0536, er1  ; XREF OUT: 0x00FF0536:byte_FF0536
  00004A04  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF0536:byte_FF0536
  00004A06  7FE17270          bclr    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
loc_4A0A:
  ; XREF IN: 0x00004A14(Code_Near_Jump)
  00004A0A  6A00E1D5          mov.b   @0xFFFFE1D5:16, r0h  ; XREF OUT: 0xFFFFE1D5
  00004A0E  4606              bne     loc_4A16:8  ; XREF OUT: 0x00004A16:loc_4A16
  00004A10  28E1              mov.b   @0xFFFFFFE1:8, r0l  ; XREF OUT: 0xFFFFFFE1
  00004A12  7768              bld     #6, r0l
  00004A14  45F4              bcs     loc_4A0A:8  ; XREF OUT: 0x00004A0A:loc_4A0A
loc_4A16:
  ; XREF IN: 0x00004A0E(Code_Near_Jump)
  00004A16  0C00              mov.b   r0h, r0h
  00004A18  461E              bne     loc_4A38:8  ; XREF OUT: 0x00004A38:loc_4A38
  00004A1A  F802              mov.b   #2, r0l
  00004A1C  6A88E285          mov.b   r0l, @0xFFFFE285:16  ; XREF OUT: 0xFFFFE285
  00004A20  6A3800FF00017070  bset    #7, @dword_FF0001:32  ; XREF OUT: 0x00FF0001:dword_FF0001
  00004A28  7900055A          mov.w   #0x55A, r0
  00004A2C  7D007070          bset    #7, @er0
  00004A30  7D007050          bset    #5, @er0
  00004A34  F201              mov.b   #1, r2h
  00004A36  400C              bra     loc_4A44:8  ; XREF OUT: 0x00004A44:loc_4A44
loc_4A38:
  ; XREF IN: 0x00004A18(Code_Near_Jump)
  00004A38  7FE17070          bset    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00004A3C  681A              mov.b   @er1, r2l
  00004A3E  68FA              mov.b   r2l, @sp
  00004A40  1888              sub.b   r0l, r0l
  00004A42  6898              mov.b   r0l, @er1
loc_4A44:
  ; XREF IN: 0x000049C2(Code_Near_Jump), 0x000049CA(Code_Near_Jump), 0x00004A36(Code_Near_Jump)
  00004A44  0C28              mov.b   r2h, r0l
  00004A46  0BF7              inc.l   #2, sp
  00004A48  6D72              pop.w   r2
  00004A4A  5470              rts
