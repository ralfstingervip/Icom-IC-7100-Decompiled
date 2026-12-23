; ============================================================================
; Function: sub_FFF10333
; Address:  0xFFF10333 - 0xFFF103F4 (size=193 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F658 (sub_FFF0F487) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF5677A (sub_FFF5677A) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF56828 (sub_FFF56828) [Code_Near_Call]
; ============================================================================

sub_FFF10333:
  ; XREF IN: 0xFFF0F658(Code_Near_Call)
  FFF10333  6E6A              pushm   r6-r10
  FFF10335  FBA222340000      mov.l   #byte_3422, r10  ; XREF OUT: 0x00003422:byte_3422
  FFF1033B  FB9220340000      mov.l   #byte_3420, r9  ; XREF OUT: 0x00003420:byte_3420
  FFF10341  66E1              mov.l   #0Eh, r1
  FFF10343  5CA8              movu.w  [r10], r8
  FFF10345  5C97              movu.w  [r9], r7
  FFF10347  396F0A            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1034A  396F0A            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF1034D  39A10A            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10350  6A28              shar    #2, r8
  FFF10352  6A27              shar    #2, r7
  FFF10354  6101              cmp     #0, r1
  FFF10356  3A9B00            beq.w   loc_FFF103F1  ; XREF OUT: 0xFFF103F1:loc_FFF103F1
  FFF10359  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1035F  F457              btst    #7, [r5].b
  FFF10361  FCDB11            scne.l  r1
  FFF10364  5F84              movu.w  r8, r4
  FFF10366  5F75              movu.w  r7, r5
  FFF10368  4754              cmp     r5, r4
  FFF1036A  214C              bne.b   loc_FFF103B6  ; XREF OUT: 0xFFF103B6:loc_FFF103B6
  FFF1036C  5C95              movu.w  [r9], r5
  FFF1036E  FB3266D60000      mov.l   #byte_D666, r3  ; XREF OUT: 0x0000D666:byte_D666
  FFF10374  C335              mov.b   r5, [r3]
  FFF10376  05046404          bsr.a   sub_FFF5677A  ; XREF OUT: 0xFFF5677A:sub_FFF5677A
  FFF1037A  FB3266D60000      mov.l   #byte_D666, r3  ; XREF OUT: 0x0000D666:byte_D666
  FFF10380  5834              movu.b  [r3], r4
  FFF10382  5F85              movu.w  r8, r5
  FFF10384  FDA246            shar    #2, r4, r6
  FFF10387  6C26              shll    #2, r6
  FFF10389  D3A6              mov.w   r6, [r10]
  FFF1038B  5F66              movu.w  r6, r6
  FFF1038D  6A26              shar    #2, r6
  FFF1038F  D394              mov.w   r4, [r9]
  FFF10391  5F64              movu.w  r6, r4
  FFF10393  4754              cmp     r5, r4
  FFF10395  2049              beq.b   loc_FFF103DE  ; XREF OUT: 0xFFF103DE:loc_FFF103DE
  FFF10397  FB3224340000      mov.l   #byte_3424, r3  ; XREF OUT: 0x00003424:byte_3424
  FFF1039D  FB5226340000      mov.l   #byte_3426, r5  ; XREF OUT: 0x00003426:byte_3426
  FFF103A3  5C34              movu.w  [r3], r4
  FFF103A5  5C53              movu.w  [r5], r3
  FFF103A7  6013              sub     #1, r3
  FFF103A9  4734              cmp     r3, r4
  FFF103AB  2B33              ble.b   loc_FFF103DE  ; XREF OUT: 0xFFF103DE:loc_FFF103DE
  FFF103AD  7541FF            mov.l   #-1, r1
  FFF103B0  05FDB401          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF103B4  2E2A              bra.b   loc_FFF103DE  ; XREF OUT: 0xFFF103DE:loc_FFF103DE
loc_FFF103B6:
  ; XREF IN: 0xFFF1036A(Code_Near_Jump)
  FFF103B6  6101              cmp     #0, r1
  FFF103B8  15                beq.s   loc_FFF103BD  ; XREF OUT: 0xFFF103BD:loc_FFF103BD
  FFF103B9  5CA1              movu.w  [r10], r1
  FFF103BB  2E13              bra.b   loc_FFF103CE  ; XREF OUT: 0xFFF103CE:loc_FFF103CE
loc_FFF103BD:
  ; XREF IN: 0xFFF103B8(Code_Near_Jump)
  FFF103BD  5CA4              movu.w  [r10], r4
  FFF103BF  FB3224340000      mov.l   #byte_3424, r3  ; XREF OUT: 0x00003424:byte_3424
  FFF103C5  6234              add     #3, r4
  FFF103C7  5C31              movu.w  [r3], r1
  FFF103C9  5F45              movu.w  r4, r5
  FFF103CB  FC1751            min     r5, r1
loc_FFF103CE:
  ; XREF IN: 0xFFF103BB(Code_Near_Jump)
  FFF103CE  FB3266D60000      mov.l   #byte_D666, r3  ; XREF OUT: 0x0000D666:byte_D666
  FFF103D4  D391              mov.w   r1, [r9]
  FFF103D6  C331              mov.b   r1, [r3]
  FFF103D8  6431              and     #3, r1
  FFF103DA  054E6404          bsr.a   sub_FFF56828  ; XREF OUT: 0xFFF56828:sub_FFF56828
loc_FFF103DE:
  ; XREF IN: 0xFFF10395(Code_Near_Jump), 0xFFF103AB(Code_Near_Jump), 0xFFF103B4(Code_Near_Jump)
  FFF103DE  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF103E4  F456              btst    #6, [r5].b
  FFF103E6  13                beq.s   loc_FFF103E9  ; XREF OUT: 0xFFF103E9:loc_FFF103E9
  FFF103E7  F05E              bclr    #6, [r5].b
loc_FFF103E9:
  ; XREF IN: 0xFFF103E6(Code_Near_Jump)
  FFF103E9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF103EF  F054              bset    #4, [r5].b
loc_FFF103F1:
  ; XREF IN: 0xFFF10356(Code_Near_Jump)
  FFF103F1  3F6A05            rtsd    #14h, r6-r10
