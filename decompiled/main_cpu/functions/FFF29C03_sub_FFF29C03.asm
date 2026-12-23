; ============================================================================
; Function: sub_FFF29C03
; Address:  0xFFF29C03 - 0xFFF29C1E (size=27 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF069B7 (sub_FFF0698B) [Code_Near_Call]
;   <- 0xFFF06A0E (sub_FFF0698B) [Code_Near_Call]
;   <- 0xFFF06AA9 (sub_FFF06A88) [Code_Near_Call]
;   <- 0xFFF29A15 (sub_FFF299ED) [Code_Near_Call]
;   <- 0xFFF29AB2 (sub_FFF29A8D) [Code_Near_Call]
;   <- 0xFFF29C43 (sub_FFF29C1E) [Code_Near_Call]
;   <- 0xFFF2CFF7 (sub_FFF2CF83) [Code_Near_Call]
;   <- 0xFFF35AE4 (sub_FFF35ACD) [Code_Near_Call]
;   <- 0xFFF3E985 (sub_FFF3E959) [Code_Near_Call]
;   <- 0xFFF3E993 (sub_FFF3E959) [Code_Near_Call]
;   <- 0xFFF3E9E5 (sub_FFF3E9C7) [Code_Near_Call]
;   <- 0xFFF3E9F3 (sub_FFF3E9C7) [Code_Near_Call]
;   <- 0xFFF3EA58 (sub_FFF3EA31) [Code_Near_Call]
;   <- 0xFFF3F7F7 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F805 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F85A (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF3F868 (sub_FFF3F790) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF29C03:
  ; XREF IN: 0xFFF069B7(Code_Near_Call), 0xFFF06A0E(Code_Near_Call), 0xFFF06AA9(Code_Near_Call), 0xFFF29A15(Code_Near_Call), 0xFFF29AB2(Code_Near_Call), 0xFFF29C43(Code_Near_Call), 0xFFF2CFF7(Code_Near_Call), 0xFFF35AE4(Code_Near_Call), ... (+9)
  FFF29C03  7EA6              push.l  r6
  FFF29C05  EF16              mov.l   r1, r6
  FFF29C07  3962FF            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29C0A  EF15              mov.l   r1, r5
  FFF29C0C  6335              mul     #3, r5
  FFF29C0E  5B66              movu.b  r6, r6
  FFF29C10  FB424455F8FF      mov.l   #unk_FFF85544, r4  ; XREF OUT: 0xFFF85544:unk_FFF85544
  FFF29C16  4B65              add     r6, r5
  FFF29C18  FE6541            mov.l   [r5, r4], r1
  FFF29C1B  3F6601            rtsd    #4, r6-r6
