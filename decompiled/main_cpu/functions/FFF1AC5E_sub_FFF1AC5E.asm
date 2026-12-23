; ============================================================================
; Function: sub_FFF1AC5E
; Address:  0xFFF1AC5E - 0xFFF1AC8D (size=47 bytes, chunks=1)
; Callers (20):
;   <- 0xFFF1EEAA (sub_FFF1EE9A) [Code_Near_Call]
;   <- 0xFFF1F02B (sub_FFF1F00D) [Code_Near_Call]
;   <- 0xFFF1F0C3 (sub_FFF1F09B) [Code_Near_Call]
;   <- 0xFFF1F1BF (sub_FFF1F1B1) [Code_Near_Call]
;   <- 0xFFF1F302 (sub_FFF1F2E7) [Code_Near_Call]
;   <- 0xFFF1F405 (sub_FFF1F3DE) [Code_Near_Call]
;   <- 0xFFF1F772 (sub_FFF1F761) [Code_Near_Call]
;   <- 0xFFF1F7C4 (sub_FFF1F7F5) [Code_Near_Call]
;   <- 0xFFF20935 (sub_FFF208FF) [Code_Near_Call]
;   <- 0xFFF20C4D (sub_FFF20C2A) [Code_Near_Call]
;   <- 0xFFF20E1C (sub_FFF20DFF) [Code_Near_Call]
;   <- 0xFFF21612 (sub_FFF215E0) [Code_Near_Call]
;   <- 0xFFF21A3C (sub_FFF219FD) [Code_Near_Call]
;   <- 0xFFF23694 (sub_FFF23686) [Code_Near_Call]
;   <- 0xFFF236D6 (sub_FFF236AF) [Code_Near_Call]
;   <- 0xFFF2AD80 (sub_FFF2AD77) [Code_Near_Jump]
;   <- 0xFFF39E86 (sub_FFF39E5C) [Code_Near_Call]
;   <- 0xFFF3AB7C (sub_FFF3AB5C) [Code_Near_Call]
;   <- 0xFFF42547 (sub_FFF42500) [Code_Near_Call]
;   <- 0xFFF43706 (sub_FFF436F6) [Code_Near_Call]
; ============================================================================

sub_FFF1AC5E:
  ; XREF IN: 0xFFF1EEAA(Code_Near_Call), 0xFFF1F02B(Code_Near_Call), 0xFFF1F0C3(Code_Near_Call), 0xFFF1F1BF(Code_Near_Call), 0xFFF1F302(Code_Near_Call), 0xFFF1F405(Code_Near_Call), 0xFFF1F772(Code_Near_Call), 0xFFF1F7C4(Code_Near_Call), ... (+12)
  FFF1AC5E  7EA6              push.l  r6
  FFF1AC60  EF46              mov.l   r4, r6
  FFF1AC62  5B24              movu.b  r2, r4
  FFF1AC64  5B35              movu.b  r3, r5
  FFF1AC66  6106              cmp     #0, r6
  FFF1AC68  2012              beq.b   loc_FFF1AC7A  ; XREF OUT: 0xFFF1AC7A:loc_FFF1AC7A
  FFF1AC6A  6211              add     #1, r1
  FFF1AC6C  5B1F              movu.b  r1, r15
  FFF1AC6E  475F              cmp     r5, r15
  FFF1AC70  2A06              bgt.b   loc_FFF1AC76  ; XREF OUT: 0xFFF1AC76:loc_FFF1AC76
  FFF1AC72  474F              cmp     r4, r15
  FFF1AC74  2814              bge.b   loc_FFF1AC88  ; XREF OUT: 0xFFF1AC88:loc_FFF1AC88
loc_FFF1AC76:
  ; XREF IN: 0xFFF1AC70(Code_Near_Jump)
  FFF1AC76  EF4F              mov.l   r4, r15
  FFF1AC78  2E10              bra.b   loc_FFF1AC88  ; XREF OUT: 0xFFF1AC88:loc_FFF1AC88
loc_FFF1AC7A:
  ; XREF IN: 0xFFF1AC68(Code_Near_Jump)
  FFF1AC7A  6011              sub     #1, r1
  FFF1AC7C  5B1F              movu.b  r1, r15
  FFF1AC7E  474F              cmp     r4, r15
  FFF1AC80  2906              blt.b   loc_FFF1AC86  ; XREF OUT: 0xFFF1AC86:loc_FFF1AC86
  FFF1AC82  475F              cmp     r5, r15
  FFF1AC84  2B04              ble.b   loc_FFF1AC88  ; XREF OUT: 0xFFF1AC88:loc_FFF1AC88
loc_FFF1AC86:
  ; XREF IN: 0xFFF1AC80(Code_Near_Jump)
  FFF1AC86  EF5F              mov.l   r5, r15
loc_FFF1AC88:
  ; XREF IN: 0xFFF1AC74(Code_Near_Jump), 0xFFF1AC78(Code_Near_Jump), 0xFFF1AC84(Code_Near_Jump)
  FFF1AC88  5BF1              movu.b  r15, r1
  FFF1AC8A  3F6601            rtsd    #4, r6-r6
