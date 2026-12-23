; ============================================================================
; Function: sub_FFF57A78
; Address:  0xFFF57A78 - 0xFFF57A8A (size=18 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF119AF (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11B7F (sub_FFF11B43) [Code_Near_Call]
;   <- 0xFFF3DAE8 (sub_FFF3DAA5) [Code_Near_Call]
;   <- 0xFFF51E4F (sub_FFF51DE2) [Code_Near_Call]
;   <- 0xFFF62166 (sub_FFF6215A) [Code_Near_Call]
;   <- 0xFFF62185 (sub_FFF6215A) [Code_Near_Call]
;   <- 0xFFF65BD5 (sub_FFF65B7E) [Code_Near_Call]
;   <- 0xFFF65BF5 (sub_FFF65B7E) [Code_Near_Call]
;   <- 0xFFF65C37 (sub_FFF65B7E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD57: '        '
; ============================================================================

sub_FFF57A78:
  ; XREF IN: 0xFFF119AF(Code_Near_Call), 0xFFF11B7F(Code_Near_Call), 0xFFF3DAE8(Code_Near_Call), 0xFFF51E4F(Code_Near_Call), 0xFFF62166(Code_Near_Call), 0xFFF62185(Code_Near_Call), 0xFFF65BD5(Code_Near_Call), 0xFFF65BF5(Code_Near_Call), ... (+1)
  FFF57A78  FB2257CDF9FF      mov.l   #asc_FFF9CD57, r2; "        "  ; XREF OUT: 0xFFF9CD57:asc_FFF9CD57
  FFF57A7E  6683              mov.l   #8, r3
  FFF57A80  057B3B02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF57A84  6101              cmp     #0, r1
  FFF57A86  FCDB10            sceq.l  r1
  FFF57A89  02                rts
