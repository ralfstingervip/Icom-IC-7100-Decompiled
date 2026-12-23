; ============================================================================
; Function: sub_4BB4
; Address:  0x00004BB4 - 0x00004BDC (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0x00005184 (sub_4E06) [Code_Near_Call]
; ============================================================================

sub_4BB4:
  ; XREF IN: 0x00005184(Code_Near_Call)
  00004BB4  01106DF2          stm.l   er2-er3, @-sp
  00004BB8  0F82              mov.l   er0, er2
  00004BBA  7FE27220          bclr    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004BBE  F802              mov.b   #2, r0l
  00004BC0  7A0300005FA8      mov.l   #0x5FA8, er3
  00004BC6  5D30              jsr     @er3  ; XREF OUT: 0x00005FA8:sub_5FA8
  00004BC8  6828              mov.b   @er2, r0l
  00004BCA  5D30              jsr     @er3
  00004BCC  6E280001          mov.b   @(1:16,er2), r0l
  00004BD0  5D30              jsr     @er3
  00004BD2  7FE27020          bset    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004BD6  01106D73          ldm.l   @sp+, er2-er3
  00004BDA  5470              rts
