; ============================================================================
; Function: sub_FFF1A958
; Address:  0xFFF1A958 - 0xFFF1A96B (size=19 bytes, chunks=1)
; Callers (133):
;   <- 0xFFF0751A (sub_FFF07504) [Code_Near_Call]
;   <- 0xFFF075C8 (sub_FFF075B0) [Code_Near_Call]
;   <- 0xFFF07619 (sub_FFF075FF) [Code_Near_Call]
;   <- 0xFFF079BE (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF082F9 (sub_FFF082E7) [Code_Near_Call]
;   <- 0xFFF08F96 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09669 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09671 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09710 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0971D (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0984C (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09854 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF098BE (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF098C7 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0B73C (sub_FFF0B727) [Code_Near_Call]
;   <- 0xFFF0B783 (sub_FFF0B771) [Code_Near_Call]
;   <- 0xFFF117F1 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF117F9 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11801 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11809 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11815 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF1181D (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11858 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11868 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11878 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11888 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF1A9B3 (sub_FFF1A9AD) [Code_Near_Call]
;   <- 0xFFF28365 (sub_FFF283D4) [Code_Near_Call]
;   <- 0xFFF2CB96 (sub_FFF2CB80) [Code_Near_Call]
;   <- 0xFFF2DB99 (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF2DBA1 (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF304B8 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF304C1 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF304C9 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF323D4 (sub_FFF323C2) [Code_Near_Call]
;   <- 0xFFF323DD (sub_FFF323C2) [Code_Near_Call]
;   <- 0xFFF323E5 (sub_FFF323C2) [Code_Near_Call]
;   <- 0xFFF3265C (sub_FFF325E7) [Code_Near_Call]
;   <- 0xFFF32665 (sub_FFF325E7) [Code_Near_Call]
;   <- 0xFFF3266E (sub_FFF325E7) [Code_Near_Call]
;   <- 0xFFF4963D (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49645 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF4964E (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49657 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49660 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49669 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF4967E (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49687 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49690 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49699 (sub_FFF4957B) [Code_Near_Call]
;   ... (83 more callers)
; ============================================================================

sub_FFF1A958:
  ; XREF IN: 0xFFF0751A(Code_Near_Call), 0xFFF075C8(Code_Near_Call), 0xFFF07619(Code_Near_Call), 0xFFF079BE(Code_Near_Call), 0xFFF082F9(Code_Near_Call), 0xFFF08F96(Code_Near_Call), 0xFFF09669(Code_Near_Call), 0xFFF09671(Code_Near_Call), ... (+125)
  FFF1A958  EF15              mov.l   r1, r5
  FFF1A95A  7625F000          and     #0F0h, r5
  FFF1A95E  6815              shlr    #1, r5
  FFF1A960  64F1              and     #0Fh, r1
  FFF1A962  4B51              add     r5, r1
  FFF1A964  6825              shlr    #2, r5
  FFF1A966  4B51              add     r5, r1
  FFF1A968  5B11              movu.b  r1, r1
  FFF1A96A  02                rts
