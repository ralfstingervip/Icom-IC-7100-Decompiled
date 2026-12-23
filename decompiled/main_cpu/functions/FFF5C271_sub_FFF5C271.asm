; ============================================================================
; Function: sub_FFF5C271
; Address:  0xFFF5C271 - 0xFFF5C2BF (size=78 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5C559 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C5F4 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C618 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
; ============================================================================

sub_FFF5C271:
  ; XREF IN: 0xFFF5C559(Code_Near_Call), 0xFFF5C5F4(Code_Near_Call), 0xFFF5C618(Code_Near_Call)
  FFF5C271  7EA6              push.l  r6
  FFF5C273  EF26              mov.l   r2, r6
  FFF5C275  B20A              movu.b  arg_1[sp], r2
  FFF5C277  EF45              mov.l   r4, r5
  FFF5C279  EF1F              mov.l   r1, r15
  FFF5C27B  EF34              mov.l   r3, r4
  FFF5C27D  5B51              movu.b  r5, r1
  FFF5C27F  B203              movu.b  arg_0[sp], r3
  FFF5C281  58F5              movu.b  [r15], r5
  FFF5C283  6102              cmp     #0, r2
  FFF5C285  2013              beq.b   loc_FFF5C298  ; XREF OUT: 0xFFF5C298:loc_FFF5C298
  FFF5C287  4715              cmp     r1, r5
  FFF5C289  2133              bne.b   loc_FFF5C2BC  ; XREF OUT: 0xFFF5C2BC:loc_FFF5C2BC
  FFF5C28B  5865              movu.b  [r6], r5
  FFF5C28D  4753              cmp     r5, r3
  FFF5C28F  2A2D              bgt.b   loc_FFF5C2BC  ; XREF OUT: 0xFFF5C2BC:loc_FFF5C2BC
  FFF5C291  6215              add     #1, r5
  FFF5C293  C365              mov.b   r5, [r6]
  FFF5C295  3F6601            rtsd    #4, r6-r6
loc_FFF5C298:
  ; XREF IN: 0xFFF5C285(Code_Near_Jump)
  FFF5C298  5B44              movu.b  r4, r4
  FFF5C29A  4745              cmp     r4, r5
  FFF5C29C  2120              bne.b   loc_FFF5C2BC  ; XREF OUT: 0xFFF5C2BC:loc_FFF5C2BC
  FFF5C29E  5864              movu.b  [r6], r4
  FFF5C2A0  4734              cmp     r3, r4
  FFF5C2A2  2112              bne.b   loc_FFF5C2B4  ; XREF OUT: 0xFFF5C2B4:loc_FFF5C2B4
  FFF5C2A4  4715              cmp     r1, r5
  FFF5C2A6  2016              beq.b   loc_FFF5C2BC  ; XREF OUT: 0xFFF5C2BC:loc_FFF5C2BC
  FFF5C2A8  C3F1              mov.b   r1, [r15]
  FFF5C2AA  39C6F8            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5C2AD  6011              sub     #1, r1
  FFF5C2AF  C361              mov.b   r1, [r6]
  FFF5C2B1  3F6601            rtsd    #4, r6-r6
loc_FFF5C2B4:
  ; XREF IN: 0xFFF5C2A2(Code_Near_Jump)
  FFF5C2B4  4743              cmp     r4, r3
  FFF5C2B6  2A06              bgt.b   loc_FFF5C2BC  ; XREF OUT: 0xFFF5C2BC:loc_FFF5C2BC
  FFF5C2B8  6014              sub     #1, r4
  FFF5C2BA  C364              mov.b   r4, [r6]
loc_FFF5C2BC:
  ; XREF IN: 0xFFF5C289(Code_Near_Jump), 0xFFF5C28F(Code_Near_Jump), 0xFFF5C29C(Code_Near_Jump), 0xFFF5C2A6(Code_Near_Jump), 0xFFF5C2B6(Code_Near_Jump)
  FFF5C2BC  3F6601            rtsd    #4, r6-r6
