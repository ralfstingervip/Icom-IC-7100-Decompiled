; ============================================================================
; Function: sub_FFF4E661
; Address:  0xFFF4E661 - 0xFFF4E675 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17626 (sub_FFF17626) [Code_Near_Call]
;   <- 0xFFF28FC5 (sub_FFF28FBC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4E5F4 (sub_FFF4E5F4) [Code_Near_Call]
;   -> 0xFFF57EA9 (sub_FFF57EA9) [Code_Near_Call]
;   -> 0xFFF57E9A (sub_FFF57E9A) [Code_Near_Call]
;   -> 0xFFF57EA9 (sub_FFF57EA9) [Code_Near_Jump]
; ============================================================================

sub_FFF4E661:
  ; XREF IN: 0xFFF17626(Code_Near_Call), 0xFFF28FC5(Code_Near_Call)
  FFF4E661  08                bra.s   loc_FFF4E669  ; XREF OUT: 0xFFF4E669:loc_FFF4E669
loc_FFF4E662:
  ; XREF IN: 0xFFF4E66F(Code_Near_Jump)
  FFF4E662  3992FF            bsr.w   sub_FFF4E5F4  ; XREF OUT: 0xFFF4E5F4:sub_FFF4E5F4
  FFF4E665  05449800          bsr.a   sub_FFF57EA9  ; XREF OUT: 0xFFF57EA9:sub_FFF57EA9
loc_FFF4E669:
  ; XREF IN: 0xFFF4E661(Code_Near_Jump)
  FFF4E669  05319800          bsr.a   sub_FFF57E9A  ; XREF OUT: 0xFFF57E9A:sub_FFF57E9A
  FFF4E66D  6101              cmp     #0, r1
  FFF4E66F  21F3              bne.b   loc_FFF4E662  ; XREF OUT: 0xFFF4E662:loc_FFF4E662
  FFF4E671  04389800          bra.a   sub_FFF57EA9  ; XREF OUT: 0xFFF57EA9:sub_FFF57EA9
