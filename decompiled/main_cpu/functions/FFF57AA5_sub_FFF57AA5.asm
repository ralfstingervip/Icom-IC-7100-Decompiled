; ============================================================================
; Function: sub_FFF57AA5
; Address:  0xFFF57AA5 - 0xFFF57AB7 (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF65BCA (sub_FFF65B7E) [Code_Near_Call]
;   <- 0xFFF65BEA (sub_FFF65B7E) [Code_Near_Call]
;   <- 0xFFF6F3C1 (sub_FFF6F2B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD4E: 'DIRECT  '
; ============================================================================

sub_FFF57AA5:
  ; XREF IN: 0xFFF65BCA(Code_Near_Call), 0xFFF65BEA(Code_Near_Call), 0xFFF6F3C1(Code_Near_Call)
  FFF57AA5  FB224ECDF9FF      mov.l   #aDirect, r2; "DIRECT  "  ; XREF OUT: 0xFFF9CD4E:aDirect
  FFF57AAB  6683              mov.l   #8, r3
  FFF57AAD  054E3B02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF57AB1  6101              cmp     #0, r1
  FFF57AB3  FCDB10            sceq.l  r1
  FFF57AB6  02                rts
