; ============================================================================
; Function: sub_1200
; Address:  0x00001200 - 0x00001272 (size=114 bytes, chunks=1)
; Callers (12):
;   <- 0x00001274 (sub_1272) [Code_Near_Call]
;   <- 0x0000127A (sub_1272) [Code_Near_Call]
;   <- 0x00001280 (sub_1272) [Code_Near_Call]
;   <- 0x00001286 (sub_1272) [Code_Near_Call]
;   <- 0x0000128C (sub_1272) [Code_Near_Call]
;   <- 0x00001338 (sub_12E4) [Code_Near_Call]
;   <- 0x0000150A (sub_1452) [Code_Near_Call]
;   <- 0x00001546 (sub_1452) [Code_Near_Call]
;   <- 0x0000157E (sub_1452) [Code_Near_Call]
;   <- 0x00001584 (sub_1452) [Code_Near_Call]
;   <- 0x00001616 (sub_1452) [Code_Near_Call]
;   <- 0x0000161E (sub_1452) [Code_Near_Call]
; Callees (1):
;   -> 0x00001196 (sub_1196) [Code_Near_Call]
; ============================================================================

sub_1200:
  ; XREF IN: 0x00001274(Code_Near_Call), 0x0000127A(Code_Near_Call), 0x00001280(Code_Near_Call), 0x00001286(Code_Near_Call), 0x0000128C(Code_Near_Call), 0x00001338(Code_Near_Call), 0x0000150A(Code_Near_Call), 0x00001546(Code_Near_Call), ... (+4)
  00001200  01206DF4          stm.l   er4-er6, @-sp
  00001204  1B87              subs    #2, sp
  00001206  0C8C              mov.b   r0l, r4l
  00001208  20E0              mov.b   @0xFFFFFFE0:8, r0h  ; XREF OUT: 0xFFFFFFE0
  0000120A  7710              bld     #1, r0h
  0000120C  445C              bcc     loc_126A:8  ; XREF OUT: 0x0000126A:loc_126A
loc_120E:
  ; XREF IN: 0x00001212(Code_Near_Jump)
  0000120E  20E1              mov.b   @0xFFFFFFE1:8, r0h  ; XREF OUT: 0xFFFFFFE1
  00001210  7760              bld     #6, r0h
  00001212  44FA              bcc     loc_120E:8  ; XREF OUT: 0x0000120E:loc_120E
loc_1214:
  ; XREF IN: 0x0000122E(Code_Near_Jump)
  00001214  7FE17270          bclr    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
loc_1218:
  ; XREF IN: 0x00001222(Code_Near_Jump)
  00001218  20E1              mov.b   @0xFFFFFFE1:8, r0h  ; XREF OUT: 0xFFFFFFE1
  0000121A  7760              bld     #6, r0h
  0000121C  4412              bcc     loc_1230:8  ; XREF OUT: 0x00001230:loc_1230
  0000121E  20E0              mov.b   @0xFFFFFFE0:8, r0h  ; XREF OUT: 0xFFFFFFE0
  00001220  7710              bld     #1, r0h
  00001222  45F4              bcs     loc_1218:8  ; XREF OUT: 0x00001218:loc_1218
  00001224  7FE17070          bset    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00001228  0FF0              mov.l   sp, er0
  0000122A  5E001196          jsr     sub_1196:24  ; XREF OUT: 0x00001196:sub_1196
  0000122E  40E4              bra     loc_1214:8  ; XREF OUT: 0x00001214:loc_1214
loc_1230:
  ; XREF IN: 0x0000121C(Code_Near_Jump)
  00001230  7A0600FF0001      mov.l   #dword_FF0001, er6  ; XREF OUT: 0x00FF0001:dword_FF0001
  00001236  7D607070          bset    #7, @er6  ; XREF OUT: 0x00FF0001:dword_FF0001
  0000123A  7A0500FF055A      mov.l   #dword_FF055A, er5  ; XREF OUT: 0x00FF055A:dword_FF055A
  00001240  7D507050          bset    #5, @er5  ; XREF OUT: 0x00FF055A:dword_FF055A
loc_1244:
  ; XREF IN: 0x0000124C(Code_Near_Jump)
  00001244  7A0100FF055C      mov.l   #0xFF055C, er1
  0000124A  6810              mov.b   @er1, r0h  ; XREF OUT: 0x00FF055C
  0000124C  4AF6              bpl     loc_1244:8  ; XREF OUT: 0x00001244:loc_1244
  0000124E  6AAC00FF055B      mov.b   r4l, @dword_FF055A+1:32  ; XREF OUT: 0x00FF055B
  00001254  7D107270          bclr    #7, @er1  ; XREF OUT: 0x00FF055C
loc_1258:
  ; XREF IN: 0x0000125C(Code_Near_Jump)
  00001258  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF055C
  0000125A  7728              bld     #2, r0l
  0000125C  44FA              bcc     loc_1258:8  ; XREF OUT: 0x00001258:loc_1258
  0000125E  7D507250          bclr    #5, @er5
  00001262  7FE17070          bset    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00001266  7D607270          bclr    #7, @er6
loc_126A:
  ; XREF IN: 0x0000120C(Code_Near_Jump)
  0000126A  0BF7              inc.l   #2, sp
  0000126C  01206D76          ldm.l   @sp+, er4-er6
  00001270  5470              rts
