; ============================================================================
; Function: sub_FFF21262
; Address:  0xFFF21262 - 0xFFF212A4 (size=66 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21433 (sub_FFF213F4) [Code_Near_Call]
;   <- 0xFFF238E8 (sub_FFF238D4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Call]
; ============================================================================

sub_FFF21262:
  ; XREF IN: 0xFFF21433(Code_Near_Call), 0xFFF238E8(Code_Near_Call)
  FFF21262  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF21268  B241              movu.b  8[r4], r1
  FFF2126A  F54709            btst    #7, 9[r4].b
  FFF2126D  FCDB22            scgeu.l r2
  FFF21270  64F1              and     #0Fh, r1
  FFF21272  0515D2FE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF21276  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2127C  B245              movu.b  8[r4], r5
  FFF2127E  EF13              mov.l   r1, r3
  FFF21280  6845              shlr    #4, r5
  FFF21282  5B55              movu.b  r5, r5
  FFF21284  6C15              shll    #1, r5
  FFF21286  6363              mul     #6, r3
  FFF21288  FB2259C10000      mov.l   #byte_C159, r2  ; XREF OUT: 0x0000C159:byte_C159
  FFF2128E  4B35              add     r3, r5
  FFF21290  4B52              add     r5, r2
  FFF21292  F82500            mov.w   #0, [r2]
  FFF21295  050695FF          bsr.a   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
  FFF21299  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2129F  F056              bset    #6, [r5].b
  FFF212A1  F054              bset    #4, [r5].b
  FFF212A3  02                rts
