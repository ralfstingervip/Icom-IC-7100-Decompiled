; ============================================================================
; Function: sub_FFF3C300
; Address:  0xFFF3C300 - 0xFFF3C31E (size=30 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF090F3 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF093DB (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0942F (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09473 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0948D (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF095F0 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09960 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A1E7 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A454 (sub_FFF0A3BA) [Code_Near_Call]
;   <- 0xFFF200F6 (sub_FFF200F0) [Code_Near_Call]
;   <- 0xFFF2044A (sub_FFF20444) [Code_Near_Call]
;   <- 0xFFF21B0B (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF348BD (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF34954 (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF3881E (sub_FFF38814) [Code_Near_Call]
;   <- 0xFFF3C562 (sub_FFF3C536) [Code_Near_Jump]
;   <- 0xFFF3C5A4 (sub_FFF3C582) [Code_Near_Jump]
;   <- 0xFFF552BC (sub_FFF552A5) [Code_Near_Jump]
;   <- 0xFFF55325 (sub_FFF552EC) [Code_Near_Jump]
;   <- 0xFFF55688 (sub_FFF5566A) [Code_Near_Call]
;   <- 0xFFF55724 (sub_FFF55713) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF3C300:
  ; XREF IN: 0xFFF090F3(Code_Near_Call), 0xFFF093DB(Code_Near_Call), 0xFFF0942F(Code_Near_Call), 0xFFF09473(Code_Near_Call), 0xFFF0948D(Code_Near_Call), 0xFFF095F0(Code_Near_Call), 0xFFF09960(Code_Near_Call), 0xFFF0A1E7(Code_Near_Call), ... (+13)
  FFF3C300  7EA6              push.l  r6
  FFF3C302  5F16              movu.w  r1, r6
  FFF3C304  0A                bra.s   loc_FFF3C30E  ; XREF OUT: 0xFFF3C30E:loc_FFF3C30E
loc_FFF3C305:
  ; XREF IN: 0xFFF3C319(Code_Near_Jump)
  FFF3C305  06C54605          cmp     0Ah[r4].uw, r6
  FFF3C309  2012              beq.b   loc_FFF3C31B  ; XREF OUT: 0xFFF3C31B:loc_FFF3C31B
  FFF3C30B  3964FC            bsr.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C30E:
  ; XREF IN: 0xFFF3C304(Code_Near_Jump)
  FFF3C30E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C314  594525            movu.b  25h[r4], r5
  FFF3C317  6105              cmp     #0, r5
  FFF3C319  21EC              bne.b   loc_FFF3C305  ; XREF OUT: 0xFFF3C305:loc_FFF3C305
loc_FFF3C31B:
  ; XREF IN: 0xFFF3C309(Code_Near_Jump)
  FFF3C31B  3F6601            rtsd    #4, r6-r6
