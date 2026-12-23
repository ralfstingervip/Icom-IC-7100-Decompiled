; ============================================================================
; Function: sub_FFF1AA89
; Address:  0xFFF1AA89 - 0xFFF1AAA0 (size=23 bytes, chunks=1)
; Callers (27):
;   <- 0xFFF1AAEB (sub_FFF1AAE9) [Code_Near_Jump]
;   <- 0xFFF1EC47 (sub_FFF1EC0A) [Code_Near_Call]
;   <- 0xFFF2AF50 (sub_FFF2AF36) [Code_Near_Call]
;   <- 0xFFF2AF7E (sub_FFF2AF64) [Code_Near_Call]
;   <- 0xFFF3FB70 (sub_FFF0D49E) [Code_Near_Call]
;   <- 0xFFF507C6 (sub_FFF50768) [Code_Near_Call]
;   <- 0xFFF52371 (sub_FFF52343) [Code_Near_Call]
;   <- 0xFFF52394 (sub_FFF52343) [Code_Near_Call]
;   <- 0xFFF523E1 (sub_FFF523B2) [Code_Near_Call]
;   <- 0xFFF52415 (sub_FFF523B2) [Code_Near_Call]
;   <- 0xFFF53853 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF56F7C (sub_FFF56F61) [Code_Near_Call]
;   <- 0xFFF56F9E (sub_FFF56F83) [Code_Near_Call]
;   <- 0xFFF58C93 (sub_FFF58C82) [Code_Near_Call]
;   <- 0xFFF58D5E (sub_FFF58D4D) [Code_Near_Call]
;   <- 0xFFF58D76 (sub_FFF58D65) [Code_Near_Call]
;   <- 0xFFF59234 (sub_FFF59206) [Code_Near_Call]
;   <- 0xFFF592F1 (sub_FFF592AE) [Code_Near_Call]
;   <- 0xFFF596FC (sub_FFF596E2) [Code_Near_Call]
;   <- 0xFFF5973B (sub_FFF59733) [Code_Near_Call]
;   <- 0xFFF59E28 (sub_FFF59E12) [Code_Near_Call]
;   <- 0xFFF59E49 (sub_FFF59E33) [Code_Near_Call]
;   <- 0xFFF5AA52 (sub_FFF5AA23) [Code_Near_Call]
;   <- 0xFFF5AB1C (sub_FFF5AAFB) [Code_Near_Call]
;   <- 0xFFF5AD90 (sub_FFF5ACEE) [Code_Near_Call]
;   <- 0xFFF5BD39 (sub_FFF5BCDC) [Code_Near_Call]
;   <- 0xFFF5C4A4 (sub_FFF5C47A) [Code_Near_Call]
; ============================================================================

sub_FFF1AA89:
  ; XREF IN: 0xFFF1AAEB(Code_Near_Jump), 0xFFF1EC47(Code_Near_Call), 0xFFF2AF50(Code_Near_Call), 0xFFF2AF7E(Code_Near_Call), 0xFFF3FB70(Code_Near_Call), 0xFFF507C6(Code_Near_Call), 0xFFF52371(Code_Near_Call), 0xFFF52394(Code_Near_Call), ... (+19)
  FFF1AA89  FDA325            shar    #3, r2, r5
  FFF1AA8C  FB320CB0F9FF      mov.l   #unk_FFF9B00C, r3  ; XREF OUT: 0xFFF9B00C:unk_FFF9B00C
  FFF1AA92  6472              and     #7, r2
  FFF1AA94  4B51              add     r5, r1
  FFF1AA96  FEC235            movu.b  [r2, r3], r5
  FFF1AA99  FC3015            tst     [r1], r5
  FFF1AA9C  FCDB11            scne.l  r1
  FFF1AA9F  02                rts
