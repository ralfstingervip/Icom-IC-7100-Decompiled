; ============================================================================
; Function: sub_16CC
; Address:  0x000016CC - 0x000016FA (size=46 bytes, chunks=1)
; Callers (5):
;   <- 0x0000118C (sub_1176) [Code_Near_Call]
;   <- 0x0000132C (sub_12E4) [Code_Near_Call]
;   <- 0x00001368 (sub_1346) [Code_Near_Call]
;   <- 0x00001380 (sub_1346) [Code_Near_Call]
;   <- 0x0000139C (sub_1346) [Code_Near_Call]
; ============================================================================

sub_16CC:
  ; XREF IN: 0x0000118C(Code_Near_Call), 0x0000132C(Code_Near_Call), 0x00001368(Code_Near_Call), 0x00001380(Code_Near_Call), 0x0000139C(Code_Near_Call)
  000016CC  01106DF2          stm.l   er2-er3, @-sp
  000016D0  0F82              mov.l   er0, er2
  000016D2  18BB              sub.b   r3l, r3l
  000016D4  4016              bra     loc_16EC:8  ; XREF OUT: 0x000016EC:loc_16EC
loc_16D6:
  ; XREF IN: 0x000016F0(Code_Near_Jump)
  000016D6  6820              mov.b   @er2, r0h
  000016D8  6818              mov.b   @er1, r0l
  000016DA  1C80              cmp.b   r0l, r0h
  000016DC  4704              beq     loc_16E2:8  ; XREF OUT: 0x000016E2:loc_16E2
  000016DE  FB01              mov.b   #1, r3l
  000016E0  4010              bra     loc_16F2:8  ; XREF OUT: 0x000016F2:loc_16F2
loc_16E2:
  ; XREF IN: 0x000016DC(Code_Near_Jump)
  000016E2  0B72              inc.l   #1, er2
  000016E4  0B71              inc.l   #1, er1
  000016E6  1B58              dec.w   #1, e0
  000016E8  6FF8000C          mov.w   e0, @(arg_0:16,sp)
loc_16EC:
  ; XREF IN: 0x000016D4(Code_Near_Jump)
  000016EC  6F78000C          mov.w   @(arg_0:16,sp), e0
  000016F0  46E4              bne     loc_16D6:8  ; XREF OUT: 0x000016D6:loc_16D6
loc_16F2:
  ; XREF IN: 0x000016E0(Code_Near_Jump)
  000016F2  0CB8              mov.b   r3l, r0l
  000016F4  01106D73          ldm.l   @sp+, er2-er3
  000016F8  5470              rts
