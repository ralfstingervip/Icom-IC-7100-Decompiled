; ============================================================================
; Function: sub_4B84
; Address:  0x00004B84 - 0x00004BB4 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0x000051B6 (sub_4E06) [Code_Near_Call]
; ============================================================================

sub_4B84:
  ; XREF IN: 0x000051B6(Code_Near_Call)
  00004B84  01106DF2          stm.l   er2-er3, @-sp
  00004B88  0F82              mov.l   er0, er2
  00004B8A  7FE27220          bclr    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004B8E  F804              mov.b   #4, r0l
  00004B90  7A0300005FA8      mov.l   #0x5FA8, er3
  00004B96  5D30              jsr     @er3  ; XREF OUT: 0x00005FA8:sub_5FA8
  00004B98  6C28              mov.b   @er2+, r0l
  00004B9A  5D30              jsr     @er3
  00004B9C  6C28              mov.b   @er2+, r0l
  00004B9E  5D30              jsr     @er3
  00004BA0  6828              mov.b   @er2, r0l
  00004BA2  5D30              jsr     @er3
  00004BA4  6E280001          mov.b   @(1:16,er2), r0l
  00004BA8  5D30              jsr     @er3
  00004BAA  7FE27020          bset    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004BAE  01106D73          ldm.l   @sp+, er2-er3
  00004BB2  5470              rts
