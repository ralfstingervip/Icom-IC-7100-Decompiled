; ============================================================================
; Function: sub_FFF1C74E
; Address:  0xFFF1C74E - 0xFFF1C75C (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B90F (sub_FFF1B771) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1C924 (sub_FFF1C924) [Code_Near_Call]
;   -> 0xFFF1443A (sub_FFF1443A) [Code_Near_Call]
;   -> 0xFFF182B7 (sub_FFF182B7) [Code_Near_Call]
;   -> 0xFFF1D4BD (sub_FFF1D4BD) [Code_Near_Jump]
; ============================================================================

sub_FFF1C74E:
  ; XREF IN: 0xFFF1B90F(Code_Near_Call)
  FFF1C74E  39D601            bsr.w   sub_FFF1C924  ; XREF OUT: 0xFFF1C924:sub_FFF1C924
  FFF1C751  05E97CFF          bsr.a   sub_FFF1443A  ; XREF OUT: 0xFFF1443A:sub_FFF1443A
  FFF1C755  0562BBFF          bsr.a   sub_FFF182B7  ; XREF OUT: 0xFFF182B7:sub_FFF182B7
  FFF1C759  38640D            bra.w   sub_FFF1D4BD  ; XREF OUT: 0xFFF1D4BD:sub_FFF1D4BD
