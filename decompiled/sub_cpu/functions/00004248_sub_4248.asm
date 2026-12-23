; ============================================================================
; Function: sub_4248
; Address:  0x00004248 - 0x00004272 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0x000054CE (sub_54BE) [Code_Near_Call]
; Callees (3):
;   -> 0x00004222 (sub_4222) [Code_Near_Call]
;   -> 0x000041D8 (sub_41D8) [Code_Near_Call]
;   -> 0x000060D4 (sub_60D4) [Code_Near_Call]
; ============================================================================

sub_4248:
  ; XREF IN: 0x000054CE(Code_Near_Call)
  00004248  01106DF2          stm.l   er2-er3, @-sp
  0000424C  0F82              mov.l   er0, er2
  0000424E  0B70              inc.l   #1, er0
  00004250  55D0              bsr     sub_4222:8  ; XREF OUT: 0x00004222:sub_4222
  00004252  0F83              mov.l   er0, er3
  00004254  6828              mov.b   @er2, r0l
  00004256  5E0041D8          jsr     sub_41D8:24  ; XREF OUT: 0x000041D8:sub_41D8
  0000425A  1AA2              sub.l   er2, er2
  0000425C  0C8A              mov.b   r0l, r2l
  0000425E  0FA0              mov.l   er2, er0
  00004260  7A0105F5E100      mov.l   #0x5F5E100, er1
  00004266  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  0000426A  0AB0              add.l   er3, er0
  0000426C  01106D73          ldm.l   @sp+, er2-er3
  00004270  5470              rts
