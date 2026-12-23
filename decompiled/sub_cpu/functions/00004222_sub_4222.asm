; ============================================================================
; Function: sub_4222
; Address:  0x00004222 - 0x00004248 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0x00004250 (sub_4248) [Code_Near_Call]
; Callees (2):
;   -> 0x000041EA (sub_41EA) [Code_Near_Call]
;   -> 0x000060D4 (sub_60D4) [Code_Near_Call]
; ============================================================================

sub_4222:
  ; XREF IN: 0x00004250(Code_Near_Call)
  00004222  01106DF2          stm.l   er2-er3, @-sp
  00004226  0F82              mov.l   er0, er2
  00004228  0BF0              inc.l   #2, er0
  0000422A  55BE              bsr     sub_41EA:8  ; XREF OUT: 0x000041EA:sub_41EA
  0000422C  0D03              mov.w   r0, r3
  0000422E  1773              extu.l  er3
  00004230  0FA0              mov.l   er2, er0
  00004232  55B6              bsr     sub_41EA:8  ; XREF OUT: 0x000041EA:sub_41EA
  00004234  1770              extu.l  er0
  00004236  7A0100002710      mov.l   #0x2710, er1
  0000423C  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004240  0AB0              add.l   er3, er0
  00004242  01106D73          ldm.l   @sp+, er2-er3
  00004246  5470              rts
