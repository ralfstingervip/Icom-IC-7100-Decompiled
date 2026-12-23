; ============================================================================
; Function: sub_FFF494F2
; Address:  0xFFF494F2 - 0xFFF4955A (size=104 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF49578 (sub_FFF4955A) [Code_Near_Jump]
;   <- 0xFFF496BE (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49723 (sub_FFF4957B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF493EC (sub_FFF493EC) [Code_Near_Call]
;   -> 0xFFF49426 (sub_FFF49426) [Code_Near_Call]
; ============================================================================

sub_FFF494F2:
  ; XREF IN: 0xFFF49578(Code_Near_Jump), 0xFFF496BE(Code_Near_Call), 0xFFF49723(Code_Near_Call)
  FFF494F2  6E67              pushm   r6-r7
  FFF494F4  EF26              mov.l   r2, r6
  FFF494F6  EF17              mov.l   r1, r7
  FFF494F8  6102              cmp     #0, r2
  FFF494FA  201A              beq.b   loc_FFF49514  ; XREF OUT: 0xFFF49514:loc_FFF49514
  FFF494FC  06C97603          add     6[r7].uw, r6
  FFF49500  FB3E60EA00        mov.l   #byte_EA60, r3  ; XREF OUT: 0x0000EA60:byte_EA60
  FFF49505  EF65              mov.l   r6, r5
  FFF49507  FC2735            divu    r3, r5
  FFF4950A  4F35              mul     r3, r5
  FFF4950C  FF0456            sub     r5, r6, r4
  FFF4950F  FC2736            divu    r3, r6
  FFF49512  90FC              mov.w   r4, 6[r7]
loc_FFF49514:
  ; XREF IN: 0xFFF494FA(Code_Near_Jump)
  FFF49514  6106              cmp     #0, r6
  FFF49516  2017              beq.b   loc_FFF4952D  ; XREF OUT: 0xFFF4952D:loc_FFF4952D
  FFF49518  497604            add     4[r7], r6
  FFF4951B  EF65              mov.l   r6, r5
  FFF4951D  FD74953C          divu    #3Ch, r5 ; '<'
  FFF49521  75153C            mul     #3Ch, r5 ; '<'
  FFF49524  FF0456            sub     r5, r6, r4
  FFF49527  FD74963C          divu    #3Ch, r6 ; '<'
  FFF4952B  8174              mov.b   r4, 4[r7]
loc_FFF4952D:
  ; XREF IN: 0xFFF49516(Code_Near_Jump)
  FFF4952D  6106              cmp     #0, r6
  FFF4952F  2017              beq.b   loc_FFF49546  ; XREF OUT: 0xFFF49546:loc_FFF49546
  FFF49531  497603            add     3[r7], r6
  FFF49534  EF65              mov.l   r6, r5
  FFF49536  FD749518          divu    #18h, r5
  FFF4953A  751518            mul     #18h, r5
  FFF4953D  FF0456            sub     r5, r6, r4
  FFF49540  FD749618          divu    #18h, r6
  FFF49544  80FC              mov.b   r4, 3[r7]
loc_FFF49546:
  ; XREF IN: 0xFFF4952F(Code_Near_Jump)
  FFF49546  6106              cmp     #0, r6
  FFF49548  200F              beq.b   loc_FFF49557  ; XREF OUT: 0xFFF49557:loc_FFF49557
  FFF4954A  EF71              mov.l   r7, r1
  FFF4954C  39A0FE            bsr.w   sub_FFF493EC  ; XREF OUT: 0xFFF493EC:sub_FFF493EC
  FFF4954F  FF2216            add     r1, r6, r2
  FFF49552  EF71              mov.l   r7, r1
  FFF49554  39D2FE            bsr.w   sub_FFF49426  ; XREF OUT: 0xFFF49426:sub_FFF49426
loc_FFF49557:
  ; XREF IN: 0xFFF49548(Code_Near_Jump)
  FFF49557  3F6702            rtsd    #8, r6-r7
