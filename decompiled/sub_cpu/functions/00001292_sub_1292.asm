; ============================================================================
; Function: sub_1292
; Address:  0x00001292 - 0x000012AC (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x000012D4 (sub_12AC) [Code_Near_Call]
; ============================================================================

sub_1292:
  ; XREF IN: 0x000012D4(Code_Near_Call)
  00001292  1B87              subs    #2, sp
loc_1294:
  ; XREF IN: 0x000012A6(Code_Near_Jump)
  00001294  79080002          mov.w   #2, e0
  00001298  69F8              mov.w   e0, @sp
loc_129A:
  ; XREF IN: 0x000012A2(Code_Near_Jump)
  0000129A  6978              mov.w   @sp, e0
  0000129C  1B58              dec.w   #1, e0
  0000129E  69F8              mov.w   e0, @sp
  000012A0  6978              mov.w   @sp, e0
  000012A2  46F6              bne     loc_129A:8  ; XREF OUT: 0x0000129A:loc_129A
  000012A4  1B50              dec.w   #1, r0
  000012A6  46EC              bne     loc_1294:8  ; XREF OUT: 0x00001294:loc_1294
  000012A8  0BF7              inc.l   #2, sp
  000012AA  5470              rts
