; ============================================================================
; Function: sub_41EA
; Address:  0x000041EA - 0x00004222 (size=56 bytes, chunks=1)
; Callers (4):
;   <- 0x0000422A (sub_4222) [Code_Near_Call]
;   <- 0x00004232 (sub_4222) [Code_Near_Call]
;   <- 0x00005542 (sub_54BE) [Code_Near_Call]
;   <- 0x00005592 (sub_54BE) [Code_Near_Call]
; ============================================================================

sub_41EA:
  ; XREF IN: 0x0000422A(Code_Near_Call), 0x00004232(Code_Near_Call), 0x00005542(Code_Near_Call), 0x00005592(Code_Near_Call)
  000041EA  01106DF2          stm.l   er2-er3, @-sp
  000041EE  6801              mov.b   @er0, r1h
  000041F0  1899              sub.b   r1l, r1l
  000041F2  6E080001          mov.b   @(1:16,er0), r0l
  000041F6  1750              extu.w  r0
  000041F8  0901              add.w   r0, r1
  000041FA  0D10              mov.w   r1, r0
  000041FC  7960F0F0          and.w   #0xF0F0, r0
  00004200  1110              shlr.w  r0
  00004202  79610F0F          and.w   #0xF0F, r1
  00004206  0901              add.w   r0, r1
  00004208  1150              shlr.w  #2, r0
  0000420A  0910              add.w   r1, r0
  0000420C  0C8A              mov.b   r0l, r2l
  0000420E  1752              extu.w  r2
  00004210  0C08              mov.b   r0h, r0l
  00004212  1750              extu.w  r0
  00004214  79030064          mov.w   #0x64, r3 ; 'd'
  00004218  5230              mulxu.w r3, er0
  0000421A  0920              add.w   r2, r0
  0000421C  01106D73          ldm.l   @sp+, er2-er3
  00004220  5470              rts
