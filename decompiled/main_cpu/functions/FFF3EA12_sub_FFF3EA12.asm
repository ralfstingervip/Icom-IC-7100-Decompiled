; ============================================================================
; Function: sub_FFF3EA12
; Address:  0xFFF3EA12 - 0xFFF3EA31 (size=31 bytes, chunks=1)
; Callers (109):
;   <- 0xFFF058E7 (sub_FFF058BA) [Code_Near_Call]
;   <- 0xFFF05A34 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF07261 (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF078FB (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF07A7F (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07BEF (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07C22 (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF07C95 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF07D28 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DA5 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E8C (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF0802B (sub_FFF0801F) [Code_Near_Call]
;   <- 0xFFF08072 (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08134 (sub_FFF080D7) [Code_Near_Call]
;   <- 0xFFF082B8 (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF08E3E (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09A47 (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF0A647 (sub_FFF0A61C) [Code_Near_Call]
;   <- 0xFFF0A6B3 (sub_FFF0A686) [Code_Near_Call]
;   <- 0xFFF0B7DD (sub_FFF0B7D5) [Code_Near_Call]
;   <- 0xFFF0B9C5 (sub_FFF0B9B2) [Code_Near_Call]
;   <- 0xFFF0BA22 (sub_FFF0BA0F) [Code_Near_Call]
;   <- 0xFFF0BAA5 (sub_FFF0BA9F) [Code_Near_Call]
;   <- 0xFFF0BD80 (sub_FFF0BD6A) [Code_Near_Call]
;   <- 0xFFF0F8B9 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF10124 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10198 (sub_FFF1017A) [Code_Near_Call]
;   <- 0xFFF1BD17 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1F3EC (sub_FFF1F3DE) [Code_Near_Call]
;   <- 0xFFF1F682 (sub_FFF1F67E) [Code_Near_Call]
;   <- 0xFFF20684 (sub_FFF2066D) [Code_Near_Call]
;   <- 0xFFF2078A (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF208B1 (sub_FFF208AD) [Code_Near_Call]
;   <- 0xFFF20903 (sub_FFF208FF) [Code_Near_Call]
;   <- 0xFFF20947 (sub_FFF20941) [Code_Near_Call]
;   <- 0xFFF2097F (sub_FFF20979) [Code_Near_Call]
;   <- 0xFFF20C2E (sub_FFF20C2A) [Code_Near_Call]
;   <- 0xFFF20E03 (sub_FFF20DFF) [Code_Near_Call]
;   <- 0xFFF2176E (sub_FFF21764) [Code_Near_Call]
;   <- 0xFFF217AE (sub_FFF217A8) [Code_Near_Call]
;   <- 0xFFF21869 (sub_FFF21865) [Code_Near_Call]
;   <- 0xFFF21A23 (sub_FFF219FD) [Code_Near_Call]
;   <- 0xFFF21B42 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF21BF4 (sub_FFF21BD0) [Code_Near_Call]
;   <- 0xFFF21C71 (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF21D75 (sub_FFF21D6D) [Code_Near_Call]
;   <- 0xFFF21DE3 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21F23 (sub_FFF21F1D) [Code_Near_Call]
;   <- 0xFFF21F63 (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF2214D (sub_FFF22147) [Code_Near_Call]
;   ... (59 more callers)
; ============================================================================

sub_FFF3EA12:
  ; XREF IN: 0xFFF058E7(Code_Near_Call), 0xFFF05A34(Code_Near_Call), 0xFFF07261(Code_Near_Call), 0xFFF078FB(Code_Near_Call), 0xFFF07A7F(Code_Near_Call), 0xFFF07BEF(Code_Near_Call), 0xFFF07C22(Code_Near_Call), 0xFFF07C95(Code_Near_Call), ... (+101)
  FFF3EA12  FB52AED50000      mov.l   #byte_D5AE, r5  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EA18  5855              movu.b  [r5], r5
  FFF3EA1A  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3EA20  751524            mul     #24h, r5 ; '$'
  FFF3EA23  4B52              add     r5, r2
  FFF3EA25  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3EA2B  754324            mov.l   #24h, r3 ; '$'
  FFF3EA2E  7F8F              smovf
  FFF3EA30  02                rts
