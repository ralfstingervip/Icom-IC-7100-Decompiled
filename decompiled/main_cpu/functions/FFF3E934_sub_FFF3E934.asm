; ============================================================================
; Function: sub_FFF3E934
; Address:  0xFFF3E934 - 0xFFF3E945 (size=17 bytes, chunks=1)
; Callers (106):
;   <- 0xFFF058E3 (sub_FFF058BA) [Code_Near_Call]
;   <- 0xFFF05A30 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0725D (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF078F7 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF07A7B (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07BEB (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07C1E (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF07C4E (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF07C91 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF07D24 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DA1 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E88 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF08027 (sub_FFF0801F) [Code_Near_Call]
;   <- 0xFFF0806E (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08130 (sub_FFF080D7) [Code_Near_Call]
;   <- 0xFFF082B4 (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF08E3A (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09A43 (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF0B7D9 (sub_FFF0B7D5) [Code_Near_Call]
;   <- 0xFFF0BAA1 (sub_FFF0BA9F) [Code_Near_Call]
;   <- 0xFFF0BD7C (sub_FFF0BD6A) [Code_Near_Call]
;   <- 0xFFF0F8B5 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF10120 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10194 (sub_FFF1017A) [Code_Near_Call]
;   <- 0xFFF1BD13 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1F3E8 (sub_FFF1F3DE) [Code_Near_Call]
;   <- 0xFFF1F67E (sub_FFF1F67E) [Code_Near_Call]
;   <- 0xFFF20680 (sub_FFF2066D) [Code_Near_Call]
;   <- 0xFFF20786 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF208AD (sub_FFF208AD) [Code_Near_Call]
;   <- 0xFFF208FF (sub_FFF208FF) [Code_Near_Call]
;   <- 0xFFF20943 (sub_FFF20941) [Code_Near_Call]
;   <- 0xFFF2097B (sub_FFF20979) [Code_Near_Call]
;   <- 0xFFF20C2A (sub_FFF20C2A) [Code_Near_Call]
;   <- 0xFFF20DFF (sub_FFF20DFF) [Code_Near_Call]
;   <- 0xFFF210B6 (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210EE (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF217AA (sub_FFF217A8) [Code_Near_Call]
;   <- 0xFFF21847 (sub_FFF21847) [Code_Near_Call]
;   <- 0xFFF21865 (sub_FFF21865) [Code_Near_Call]
;   <- 0xFFF21A1F (sub_FFF219FD) [Code_Near_Call]
;   <- 0xFFF21B3E (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF21BF0 (sub_FFF21BD0) [Code_Near_Call]
;   <- 0xFFF21C6D (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF21D71 (sub_FFF21D6D) [Code_Near_Call]
;   <- 0xFFF21DDF (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21F1F (sub_FFF21F1D) [Code_Near_Call]
;   <- 0xFFF21F5F (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF22149 (sub_FFF22147) [Code_Near_Call]
;   <- 0xFFF221E6 (sub_FFF221E4) [Code_Near_Call]
;   ... (56 more callers)
; ============================================================================

sub_FFF3E934:
  ; XREF IN: 0xFFF058E3(Code_Near_Call), 0xFFF05A30(Code_Near_Call), 0xFFF0725D(Code_Near_Call), 0xFFF078F7(Code_Near_Call), 0xFFF07A7B(Code_Near_Call), 0xFFF07BEB(Code_Near_Call), 0xFFF07C1E(Code_Near_Call), 0xFFF07C4E(Code_Near_Call), ... (+98)
  FFF3E934  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3E93A  5851              movu.b  [r5], r1
  FFF3E93C  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3E942  C341              mov.b   r1, [r4]
  FFF3E944  02                rts
