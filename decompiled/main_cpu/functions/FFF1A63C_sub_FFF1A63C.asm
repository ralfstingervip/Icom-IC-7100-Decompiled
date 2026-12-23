; ============================================================================
; Function: sub_FFF1A63C
; Address:  0xFFF1A63C - 0xFFF1A678 (size=60 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0AFCD (sub_FFF0AFC2) [Code_Near_Call]
;   <- 0xFFF10C7B (sub_FFF10C32) [Code_Near_Call]
;   <- 0xFFF1A67E (sub_FFF1A678) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
; ============================================================================

sub_FFF1A63C:
  ; XREF IN: 0xFFF0AFCD(Code_Near_Call), 0xFFF10C7B(Code_Near_Call), 0xFFF1A67E(Code_Near_Call)
  FFF1A63C  7EA6              push.l  r6
  FFF1A63E  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1A644  EF16              mov.l   r1, r6
  FFF1A646  B241              movu.b  8[r4], r1
  FFF1A648  F54709            btst    #7, 9[r4].b
  FFF1A64B  FCDB22            scgeu.l r2
  FFF1A64E  64F1              and     #0Fh, r1
  FFF1A650  05373EFF          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF1A654  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1A65A  B245              movu.b  8[r4], r5
  FFF1A65C  EF13              mov.l   r1, r3
  FFF1A65E  6845              shlr    #4, r5
  FFF1A660  5B55              movu.b  r5, r5
  FFF1A662  6C15              shll    #1, r5
  FFF1A664  5B66              movu.b  r6, r6
  FFF1A666  6363              mul     #6, r3
  FFF1A668  4B65              add     r6, r5
  FFF1A66A  FF2135            add     r3, r5, r1
  FFF1A66D  FB2259C10000      mov.l   #byte_C159, r2  ; XREF OUT: 0x0000C159:byte_C159
  FFF1A673  4B21              add     r2, r1
  FFF1A675  3F6601            rtsd    #4, r6-r6
