; ============================================================================
; Function: sub_FFE216
; Address:  0x00FFE216 - 0x00FFE288 (size=114 bytes, chunks=1)
; Callers (15):
;   <- 0x00FFE28A (sub_FFE288) [Code_Near_Call]
;   <- 0x00FFE290 (sub_FFE288) [Code_Near_Call]
;   <- 0x00FFE296 (sub_FFE288) [Code_Near_Call]
;   <- 0x00FFE29C (sub_FFE288) [Code_Near_Call]
;   <- 0x00FFE2A2 (sub_FFE288) [Code_Near_Call]
;   <- 0x00FFE2FE (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE346 (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE34C (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE352 (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE358 (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE366 (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE36C (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE372 (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE378 (sub_FFE2A8) [Code_Near_Call]
;   <- 0x00FFE37E (sub_FFE2A8) [Code_Near_Call]
; Callees (1):
;   -> 0x00FFE1AC (sub_FFE1AC) [Code_Near_Call]
; ============================================================================

sub_FFE216:
  ; XREF IN: 0x00FFE28A(Code_Near_Call), 0x00FFE290(Code_Near_Call), 0x00FFE296(Code_Near_Call), 0x00FFE29C(Code_Near_Call), 0x00FFE2A2(Code_Near_Call), 0x00FFE2FE(Code_Near_Call), 0x00FFE346(Code_Near_Call), 0x00FFE34C(Code_Near_Call), ... (+7)
  00FFE216  01206DF4          stm.l   er4-er6, @-sp
  00FFE21A  1B87              subs    #2, sp
  00FFE21C  0C8C              mov.b   r0l, r4l
  00FFE21E  20E0              mov.b   @0xFFFFFFE0:8, r0h  ; XREF OUT: 0xFFFFFFE0
  00FFE220  7710              bld     #1, r0h
  00FFE222  445C              bcc     loc_FFE280:8  ; XREF OUT: 0x00FFE280:loc_FFE280
loc_FFE224:
  ; XREF IN: 0x00FFE228(Code_Near_Jump)
  00FFE224  20E1              mov.b   @0xFFFFFFE1:8, r0h  ; XREF OUT: 0xFFFFFFE1
  00FFE226  7760              bld     #6, r0h
  00FFE228  44FA              bcc     loc_FFE224:8  ; XREF OUT: 0x00FFE224:loc_FFE224
loc_FFE22A:
  ; XREF IN: 0x00FFE244(Code_Near_Jump)
  00FFE22A  7FE17270          bclr    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
loc_FFE22E:
  ; XREF IN: 0x00FFE238(Code_Near_Jump)
  00FFE22E  20E1              mov.b   @0xFFFFFFE1:8, r0h  ; XREF OUT: 0xFFFFFFE1
  00FFE230  7760              bld     #6, r0h
  00FFE232  4412              bcc     loc_FFE246:8  ; XREF OUT: 0x00FFE246:loc_FFE246
  00FFE234  20E0              mov.b   @0xFFFFFFE0:8, r0h  ; XREF OUT: 0xFFFFFFE0
  00FFE236  7710              bld     #1, r0h
  00FFE238  45F4              bcs     loc_FFE22E:8  ; XREF OUT: 0x00FFE22E:loc_FFE22E
  00FFE23A  7FE17070          bset    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00FFE23E  0FF0              mov.l   sp, er0
  00FFE240  5EFFE1AC          jsr     sub_FFE1AC:24  ; XREF OUT: 0x00FFE1AC:sub_FFE1AC
  00FFE244  40E4              bra     loc_FFE22A:8  ; XREF OUT: 0x00FFE22A:loc_FFE22A
loc_FFE246:
  ; XREF IN: 0x00FFE232(Code_Near_Jump)
  00FFE246  7A0600FF0001      mov.l   #dword_FF0001, er6  ; XREF OUT: 0x00FF0001:dword_FF0001
  00FFE24C  7D607070          bset    #7, @er6  ; XREF OUT: 0x00FF0001:dword_FF0001
  00FFE250  7A0500FF055A      mov.l   #dword_FF055A, er5  ; XREF OUT: 0x00FF055A:dword_FF055A
  00FFE256  7D507050          bset    #5, @er5  ; XREF OUT: 0x00FF055A:dword_FF055A
loc_FFE25A:
  ; XREF IN: 0x00FFE262(Code_Near_Jump)
  00FFE25A  7A0100FF055C      mov.l   #0xFF055C, er1
  00FFE260  6810              mov.b   @er1, r0h  ; XREF OUT: 0x00FF055C
  00FFE262  4AF6              bpl     loc_FFE25A:8  ; XREF OUT: 0x00FFE25A:loc_FFE25A
  00FFE264  6AAC00FF055B      mov.b   r4l, @dword_FF055A+1:32  ; XREF OUT: 0x00FF055B
  00FFE26A  7D107270          bclr    #7, @er1  ; XREF OUT: 0x00FF055C
loc_FFE26E:
  ; XREF IN: 0x00FFE272(Code_Near_Jump)
  00FFE26E  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF055C
  00FFE270  7728              bld     #2, r0l
  00FFE272  44FA              bcc     loc_FFE26E:8  ; XREF OUT: 0x00FFE26E:loc_FFE26E
  00FFE274  7D507250          bclr    #5, @er5
  00FFE278  7FE17070          bset    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00FFE27C  7D607270          bclr    #7, @er6
loc_FFE280:
  ; XREF IN: 0x00FFE222(Code_Near_Jump)
  00FFE280  0BF7              inc.l   #2, sp
  00FFE282  01206D76          ldm.l   @sp+, er4-er6
  00FFE286  5470              rts
