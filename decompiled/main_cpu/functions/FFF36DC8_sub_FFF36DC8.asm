; ============================================================================
; Function: sub_FFF36DC8
; Address:  0xFFF36DC8 - 0xFFF36DD6 (size=14 bytes, chunks=1)
; Callers (27):
;   <- 0xFFF07CBA (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E14 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07FAE (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF12D15 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1E9F1 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF21C9D (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF21DA2 (sub_FFF21D6D) [Code_Near_Call]
;   <- 0xFFF22103 (sub_FFF220DD) [Code_Near_Call]
;   <- 0xFFF221B8 (sub_FFF221A1) [Code_Near_Call]
;   <- 0xFFF22860 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF24D6F (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF25D70 (sub_FFF25D6C) [Code_Near_Call]
;   <- 0xFFF28087 (sub_FFF28066) [Code_Near_Call]
;   <- 0xFFF2B2E2 (sub_FFF2B2D0) [Code_Near_Call]
;   <- 0xFFF3416C (sub_FFF3413B) [Code_Near_Call]
;   <- 0xFFF37712 (sub_FFF37575) [Code_Near_Call]
;   <- 0xFFF379E0 (sub_FFF3799D) [Code_Near_Call]
;   <- 0xFFF3837A (sub_FFF3837A) [Code_Near_Call]
;   <- 0xFFF383B5 (sub_FFF383A8) [Code_Near_Call]
;   <- 0xFFF38CD5 (sub_FFF38CAE) [Code_Near_Call]
;   <- 0xFFF3BF93 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF3BFB1 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF3C2B9 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3EF8B (sub_FFF3EF7E) [Code_Near_Call]
;   <- 0xFFF4DCD7 (sub_FFF4DCCF) [Code_Near_Call]
;   <- 0xFFF4E6BE (sub_FFF4E6B0) [Code_Near_Call]
;   <- 0xFFF6F1D0 (sub_FFF6F1C6) [Code_Near_Call]
; ============================================================================

sub_FFF36DC8:
  ; XREF IN: 0xFFF07CBA(Code_Near_Call), 0xFFF07E14(Code_Near_Call), 0xFFF07FAE(Code_Near_Call), 0xFFF12D15(Code_Near_Call), 0xFFF1E9F1(Code_Near_Call), 0xFFF21C9D(Code_Near_Call), 0xFFF21DA2(Code_Near_Call), 0xFFF22103(Code_Near_Call), ... (+19)
  FFF36DC8  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36DCE  595134            movu.b  34h[r5], r1
  FFF36DD1  6861              shlr    #6, r1
  FFF36DD3  5B11              movu.b  r1, r1
  FFF36DD5  02                rts
