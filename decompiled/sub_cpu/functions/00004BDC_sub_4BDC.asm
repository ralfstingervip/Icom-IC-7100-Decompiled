; ============================================================================
; Function: sub_4BDC
; Address:  0x00004BDC - 0x00004BFC (size=32 bytes, chunks=1)
; Callers (4):
;   <- 0x00004D54 (sub_4C4C) [Code_Near_Call]
;   <- 0x00005478 (sub_4E06) [Code_Near_Call]
;   <- 0x00005480 (sub_4E06) [Code_Near_Call]
;   <- 0x000054AC (sub_4E06) [Code_Near_Call]
; Callees (1):
;   -> 0x00006020 (sub_6020) [Code_Near_Call]
; ============================================================================

sub_4BDC:
  ; XREF IN: 0x00004D54(Code_Near_Call), 0x00005478(Code_Near_Call), 0x00005480(Code_Near_Call), 0x000054AC(Code_Near_Call)
  00004BDC  6DF2              push.w  r2
  00004BDE  0D02              mov.w   r0, r2
  00004BE0  7FE27250          bclr    #5, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004BE4  0C28              mov.b   r2h, r0l
  00004BE6  5E006020          jsr     sub_6020:24  ; XREF OUT: 0x00006020:sub_6020
  00004BEA  0CA8              mov.b   r2l, r0l
  00004BEC  5E006020          jsr     sub_6020:24  ; XREF OUT: 0x00006020:sub_6020
  00004BF0  7FE27050          bset    #5, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004BF4  7FE27000          bset    #0, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004BF8  6D72              pop.w   r2
  00004BFA  5470              rts
