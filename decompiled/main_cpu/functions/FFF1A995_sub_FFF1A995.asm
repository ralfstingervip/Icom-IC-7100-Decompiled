; ============================================================================
; Function: sub_FFF1A995
; Address:  0xFFF1A995 - 0xFFF1A9AD (size=24 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF07437 (sub_FFF07414) [Code_Near_Call]
;   <- 0xFFF08EE1 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08FB7 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09016 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09082 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09793 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF1A9C1 (sub_FFF1A9AD) [Code_Near_Call]
;   <- 0xFFF2D5CB (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2DC05 (sub_FFF2DBDA) [Code_Near_Call]
;   <- 0xFFF2DC6D (sub_FFF2DC36) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
; ============================================================================

sub_FFF1A995:
  ; XREF IN: 0xFFF07437(Code_Near_Call), 0xFFF08EE1(Code_Near_Call), 0xFFF08FB7(Code_Near_Call), 0xFFF09016(Code_Near_Call), 0xFFF09082(Code_Near_Call), 0xFFF09793(Code_Near_Call), 0xFFF1A9C1(Code_Near_Call), 0xFFF2D5CB(Code_Near_Call), ... (+2)
  FFF1A995  6E67              pushm   r6-r7
  FFF1A997  EF16              mov.l   r1, r6
  FFF1A999  39D2FF            bsr.w   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF1A99C  EF17              mov.l   r1, r7
  FFF1A99E  716102            add     #2, r6, r1
  FFF1A9A1  76171027          mul     #2710h, r7
  FFF1A9A5  39C6FF            bsr.w   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF1A9A8  4B71              add     r7, r1
  FFF1A9AA  3F6702            rtsd    #8, r6-r7
