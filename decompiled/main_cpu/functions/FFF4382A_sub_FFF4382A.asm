; ============================================================================
; Function: sub_FFF4382A
; Address:  0xFFF4382A - 0xFFF43846 (size=28 bytes, chunks=1)
; Callers (26):
;   <- 0xFFF0AE35 (sub_FFF0AE2F) [Code_Near_Call]
;   <- 0xFFF0AE5F (sub_FFF0AE55) [Code_Near_Call]
;   <- 0xFFF12BAA (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF12C9C (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF12D29 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF131AF (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF18439 (sub_FFF18437) [Code_Near_Call]
;   <- 0xFFF187EB (sub_FFF1876A) [Code_Near_Call]
;   <- 0xFFF18872 (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF18B24 (sub_FFF18B18) [Code_Near_Call]
;   <- 0xFFF18E63 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF28096 (sub_FFF28066) [Code_Near_Call]
;   <- 0xFFF34DE2 (sub_FFF34DB4) [Code_Near_Call]
;   <- 0xFFF34E38 (sub_FFF34DB4) [Code_Near_Call]
;   <- 0xFFF359E1 (sub_FFF359DB) [Code_Near_Call]
;   <- 0xFFF35DA9 (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF35DCB (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF35F86 (sub_FFF35F84) [Code_Near_Call]
;   <- 0xFFF36746 (sub_FFF36740) [Code_Near_Call]
;   <- 0xFFF36A0D (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A288 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3AD8D (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF423EE (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF4E789 (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF68523 (sub_FFF68513) [Code_Near_Call]
;   <- 0xFFF6F194 (sub_FFF6F186) [Code_Near_Call]
; ============================================================================

sub_FFF4382A:
  ; XREF IN: 0xFFF0AE35(Code_Near_Call), 0xFFF0AE5F(Code_Near_Call), 0xFFF12BAA(Code_Near_Call), 0xFFF12C9C(Code_Near_Call), 0xFFF12D29(Code_Near_Call), 0xFFF131AF(Code_Near_Call), 0xFFF18439(Code_Near_Call), 0xFFF187EB(Code_Near_Call), ... (+18)
  FFF4382A  FB526BDB0000      mov.l   #byte_DB6B, r5  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43830  EF14              mov.l   r1, r4
  FFF43832  B0D1              movu.b  2[r5], r1
  FFF43834  6101              cmp     #0, r1
  FFF43836  210F              bne.b   loc_FFF43845  ; XREF OUT: 0xFFF43845:loc_FFF43845
  FFF43838  5B44              movu.b  r4, r4
  FFF4383A  6104              cmp     #0, r4
  FFF4383C  11                beq.s   loc_FFF43845  ; XREF OUT: 0xFFF43845:loc_FFF43845
  FFF4383D  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43843  B149              movu.b  5[r4], r1
loc_FFF43845:
  ; XREF IN: 0xFFF43836(Code_Near_Jump), 0xFFF4383C(Code_Near_Jump)
  FFF43845  02                rts
