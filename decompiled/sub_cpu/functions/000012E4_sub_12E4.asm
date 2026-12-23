; ============================================================================
; Function: sub_12E4
; Address:  0x000012E4 - 0x00001346 (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0x000016A0 (sub_1674) [Code_Near_Call]
; Callees (3):
;   -> 0x00001196 (sub_1196) [Code_Near_Call]
;   -> 0x000016CC (sub_16CC) [Code_Near_Call]
;   -> 0x00001200 (sub_1200) [Code_Near_Call]
; ============================================================================

sub_12E4:
  ; XREF IN: 0x000016A0(Code_Near_Call)
  000012E4  01106DF2          stm.l   er2-er3, @-sp
  000012E8  1B97              subs    #4, sp
  000012EA  0F82              mov.l   er0, er2
  000012EC  FB01              mov.b   #1, r3l
  000012EE  0FF0              mov.l   sp, er0
  000012F0  0BF0              inc.l   #2, er0
  000012F2  5E001196          jsr     sub_1196:24  ; XREF OUT: 0x00001196:sub_1196
  000012F6  0C88              mov.b   r0l, r0l
  000012F8  4642              bne     loc_133C:8  ; XREF OUT: 0x0000133C:loc_133C
  000012FA  1800              sub.b   r0h, r0h
loc_12FC:
  ; XREF IN: 0x00001314(Code_Near_Jump)
  000012FC  0C09              mov.b   r0h, r1l
  000012FE  1751              extu.w  r1
  00001300  0B51              inc.w   #1, r1
  00001302  17F1              exts.l  er1
  00001304  0AA1              add.l   er2, er1
  00001306  6818              mov.b   @er1, r0l
  00001308  1A91              sub.l   er1, er1
  0000130A  0C09              mov.b   r0h, r1l
  0000130C  0AA1              add.l   er2, er1
  0000130E  6898              mov.b   r0l, @er1
  00001310  0A00              inc.b   r0h
  00001312  A008              cmp.b   #8, r0h
  00001314  45E6              bcs     loc_12FC:8  ; XREF OUT: 0x000012FC:loc_12FC
  00001316  6E730002          mov.b   @(4+var_2:16,sp), r3h
  0000131A  6EA30008          mov.b   r3h, @(8:16,er2)
  0000131E  7A0100000536      mov.l   #0x536, er1
  00001324  790B0009          mov.w   #9, e3
  00001328  69FB              mov.w   e3, @sp
  0000132A  0FA0              mov.l   er2, er0
  0000132C  5E0016CC          jsr     sub_16CC:24  ; XREF OUT: 0x000016CC:sub_16CC
  00001330  0C88              mov.b   r0l, r0l
  00001332  4608              bne     loc_133C:8  ; XREF OUT: 0x0000133C:loc_133C
  00001334  18BB              sub.b   r3l, r3l
  00001336  F855              mov.b   #0x55, r0l ; 'U'
  00001338  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
loc_133C:
  ; XREF IN: 0x000012F8(Code_Near_Jump), 0x00001332(Code_Near_Jump)
  0000133C  0CB8              mov.b   r3l, r0l
  0000133E  0B97              adds    #4, sp
  00001340  01106D73          ldm.l   @sp+, er2-er3
  00001344  5470              rts
