; ============================================================================
; Function: sub_60D4
; Address:  0x000060D4 - 0x000060EC (size=24 bytes, chunks=1)
; Callers (12):
;   <- 0x0000423C (sub_4222) [Code_Near_Call]
;   <- 0x00004266 (sub_4248) [Code_Near_Call]
;   <- 0x00004EDA (sub_4E06) [Code_Near_Call]
;   <- 0x00004EE8 (sub_4E06) [Code_Near_Call]
;   <- 0x00004F00 (sub_4E06) [Code_Near_Call]
;   <- 0x00004F0E (sub_4E06) [Code_Near_Call]
;   <- 0x00004F32 (sub_4E06) [Code_Near_Call]
;   <- 0x00004F42 (sub_4E06) [Code_Near_Call]
;   <- 0x00005040 (sub_4E06) [Code_Near_Call]
;   <- 0x0000504E (sub_4E06) [Code_Near_Call]
;   <- 0x0000506A (sub_4E06) [Code_Near_Call]
;   <- 0x0000507A (sub_4E06) [Code_Near_Call]
; ============================================================================

sub_60D4:
  ; XREF IN: 0x0000423C(Code_Near_Call), 0x00004266(Code_Near_Call), 0x00004EDA(Code_Near_Call), 0x00004EE8(Code_Near_Call), 0x00004F00(Code_Near_Call), 0x00004F0E(Code_Near_Call), 0x00004F32(Code_Near_Call), 0x00004F42(Code_Near_Call), ... (+4)
  000060D4  01106DF2          stm.l   er2-er3, @-sp
  000060D8  0D82              mov.w   e0, r2
  000060DA  5212              mulxu.w r1, er2
  000060DC  0D93              mov.w   e1, r3
  000060DE  5203              mulxu.w r0, er3
  000060E0  5210              mulxu.w r1, er0
  000060E2  0928              add.w   r2, e0
  000060E4  0938              add.w   r3, e0
  000060E6  01106D73          ldm.l   @sp+, er2-er3
  000060EA  5470              rts
