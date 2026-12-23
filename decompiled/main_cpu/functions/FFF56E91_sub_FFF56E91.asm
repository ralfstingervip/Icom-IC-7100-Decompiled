; ============================================================================
; Function: sub_FFF56E91
; Address:  0xFFF56E91 - 0xFFF56E9A (size=24 bytes, chunks=2)
; Callers (6):
;   <- 0xFFF34358 (sub_FFF34336) [Code_Near_Call]
;   <- 0xFFF343D8 (sub_FFF343B0) [Code_Near_Call]
;   <- 0xFFF568E0 (sub_FFF5683D) [Code_Near_Call]
;   <- 0xFFF56969 (sub_FFF56933) [Code_Near_Call]
;   <- 0xFFF569B5 (sub_FFF569AA) [Code_Near_Call]
;   <- 0xFFF56A12 (sub_FFF569C3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56DBE (sub_FFF56DBE) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF56E91..0xFFF56E9A ---
sub_FFF56E91:
  ; XREF IN: 0xFFF34358(Code_Near_Call), 0xFFF343D8(Code_Near_Call), 0xFFF568E0(Code_Near_Call), 0xFFF56969(Code_Near_Call), 0xFFF569B5(Code_Near_Call), 0xFFF56A12(Code_Near_Call)
  FFF56E91  5B11              movu.b  r1, r1
  FFF56E93  392BFF            bsr.w   sub_FFF56DBE  ; XREF OUT: 0xFFF56DBE:sub_FFF56DBE
  FFF56E96  04098BFF          bra.a   loc_FFF4F99F  ; XREF OUT: 0xFFF4F99F:loc_FFF4F99F
; --- Chunk 0xFFF4F99F..0xFFF4F9AE ---
loc_FFF4F99F:
  ; XREF IN: 0xFFF56E96(Code_Near_Jump)
  FFF4F99F  5B11              movu.b  r1, r1
  FFF4F9A1  FB52543E0000      mov.l   #byte_3E54, r5  ; XREF OUT: 0x00003E54:byte_3E54
  FFF4F9A7  6C21              shll    #2, r1
  FFF4F9A9  4B15              add     r1, r5
  FFF4F9AB  EC51              mov.l   [r5], r1
  FFF4F9AD  02                rts
