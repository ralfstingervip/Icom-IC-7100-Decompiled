; ============================================================================
; Function: sub_FFF67535
; Address:  0xFFF67535 - 0xFFF6760A (size=213 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67740 (sub_FFF6760A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6635F (sub_FFF6635F) [Code_Near_Call]
; ============================================================================

sub_FFF67535:
  ; XREF IN: 0xFFF67740(Code_Near_Call)
  FFF67535  6E67              pushm   r6-r7
  FFF67537  FB721E1C0100      mov.l   #byte_11C1E, r7  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF6753D  5875              movu.b  [r7], r5
  FFF6753F  5B16              movu.b  r1, r6
  FFF67541  6105              cmp     #0, r5
  FFF67543  3BC400            bne.w   loc_FFF67607  ; XREF OUT: 0xFFF67607:loc_FFF67607
  FFF67546  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF6754C  5845              movu.b  [r4], r5
  FFF6754E  6105              cmp     #0, r5
  FFF67550  3A9600            beq.w   loc_FFF675E6  ; XREF OUT: 0xFFF675E6:loc_FFF675E6
  FFF67553  05D6BBFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF67557  FB32AD1B0100      mov.l   #byte_11BAD, r3  ; XREF OUT: 0x00011BAD:byte_11BAD
  FFF6755D  5835              movu.b  [r3], r5
  FFF6755F  6125              cmp     #2, r5
  FFF67561  2059              beq.b   loc_FFF675BA  ; XREF OUT: 0xFFF675BA:loc_FFF675BA
  FFF67563  7501F9            cmp     #-7, r1
  FFF67566  2054              beq.b   loc_FFF675BA  ; XREF OUT: 0xFFF675BA:loc_FFF675BA
  FFF67568  7501F4            cmp     #-0Ch, r1
  FFF6756B  210E              bne.b   loc_FFF67579  ; XREF OUT: 0xFFF67579:loc_FFF67579
  FFF6756D  6612              mov.l   #1, r2
  FFF6756F  EF21              mov.l   r2, r1
  FFF67571  3912ED            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF67574  F87402            mov.b   #2, [r7]
  FFF67577  2E4D              bra.b   loc_FFF675C4  ; XREF OUT: 0xFFF675C4:loc_FFF675C4
loc_FFF67579:
  ; XREF IN: 0xFFF6756B(Code_Near_Jump)
  FFF67579  7501F5            cmp     #-0Bh, r1
  FFF6757C  210E              bne.b   loc_FFF6758A  ; XREF OUT: 0xFFF6758A:loc_FFF6758A
  FFF6757E  6612              mov.l   #1, r2
  FFF67580  EF21              mov.l   r2, r1
  FFF67582  3901ED            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF67585  F87403            mov.b   #3, [r7]
  FFF67588  2E3C              bra.b   loc_FFF675C4  ; XREF OUT: 0xFFF675C4:loc_FFF675C4
loc_FFF6758A:
  ; XREF IN: 0xFFF6757C(Code_Near_Jump)
  FFF6758A  7501F8            cmp     #-8, r1
  FFF6758D  210E              bne.b   loc_FFF6759B  ; XREF OUT: 0xFFF6759B:loc_FFF6759B
  FFF6758F  6612              mov.l   #1, r2
  FFF67591  EF21              mov.l   r2, r1
  FFF67593  39F0EC            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF67596  F87405            mov.b   #5, [r7]
  FFF67599  2E2B              bra.b   loc_FFF675C4  ; XREF OUT: 0xFFF675C4:loc_FFF675C4
loc_FFF6759B:
  ; XREF IN: 0xFFF6758D(Code_Near_Jump)
  FFF6759B  7501ED            cmp     #-13h, r1
  FFF6759E  15                beq.s   loc_FFF675A3  ; XREF OUT: 0xFFF675A3:loc_FFF675A3
  FFF6759F  6106              cmp     #0, r6
  FFF675A1  2023              beq.b   loc_FFF675C4  ; XREF OUT: 0xFFF675C4:loc_FFF675C4
loc_FFF675A3:
  ; XREF IN: 0xFFF6759E(Code_Near_Jump)
  FFF675A3  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF675A9  5845              movu.b  [r4], r5
  FFF675AB  6105              cmp     #0, r5
  FFF675AD  14                beq.s   loc_FFF675B1  ; XREF OUT: 0xFFF675B1:loc_FFF675B1
  FFF675AE  F87404            mov.b   #4, [r7]
loc_FFF675B1:
  ; XREF IN: 0xFFF675AD(Code_Near_Jump)
  FFF675B1  6612              mov.l   #1, r2
  FFF675B3  EF21              mov.l   r2, r1
  FFF675B5  39CEEC            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF675B8  2E0C              bra.b   loc_FFF675C4  ; XREF OUT: 0xFFF675C4:loc_FFF675C4
loc_FFF675BA:
  ; XREF IN: 0xFFF67561(Code_Near_Jump), 0xFFF67566(Code_Near_Jump)
  FFF675BA  6612              mov.l   #1, r2
  FFF675BC  EF21              mov.l   r2, r1
  FFF675BE  39C5EC            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF675C1  F87401            mov.b   #1, [r7]
loc_FFF675C4:
  ; XREF IN: 0xFFF67577(Code_Near_Jump), 0xFFF67588(Code_Near_Jump), 0xFFF67599(Code_Near_Jump), 0xFFF675A1(Code_Near_Jump), 0xFFF675B8(Code_Near_Jump)
  FFF675C4  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF675CA  5845              movu.b  [r4], r5
  FFF675CC  6105              cmp     #0, r5
  FFF675CE  200C              beq.b   loc_FFF675DA  ; XREF OUT: 0xFFF675DA:loc_FFF675DA
  FFF675D0  6612              mov.l   #1, r2
  FFF675D2  EF21              mov.l   r2, r1
  FFF675D4  39AFEC            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF675D7  F87404            mov.b   #4, [r7]
loc_FFF675DA:
  ; XREF IN: 0xFFF675CE(Code_Near_Jump)
  FFF675DA  FB32AD1B0100      mov.l   #byte_11BAD, r3  ; XREF OUT: 0x00011BAD:byte_11BAD
  FFF675E0  F83400            mov.b   #0, [r3]
  FFF675E3  3F6702            rtsd    #8, r6-r7
loc_FFF675E6:
  ; XREF IN: 0xFFF67550(Code_Near_Jump)
  FFF675E6  6106              cmp     #0, r6
  FFF675E8  201F              beq.b   loc_FFF67607  ; XREF OUT: 0xFFF67607:loc_FFF67607
  FFF675EA  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF675F0  5845              movu.b  [r4], r5
  FFF675F2  6105              cmp     #0, r5
  FFF675F4  2013              beq.b   loc_FFF67607  ; XREF OUT: 0xFFF67607:loc_FFF67607
  FFF675F6  3969ED            bsr.w   sub_FFF6635F  ; XREF OUT: 0xFFF6635F:sub_FFF6635F
  FFF675F9  6101              cmp     #0, r1
  FFF675FB  200C              beq.b   loc_FFF67607  ; XREF OUT: 0xFFF67607:loc_FFF67607
  FFF675FD  6612              mov.l   #1, r2
  FFF675FF  F87404            mov.b   #4, [r7]
  FFF67602  EF21              mov.l   r2, r1
  FFF67604  397FEC            bsr.w   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
loc_FFF67607:
  ; XREF IN: 0xFFF67543(Code_Near_Jump), 0xFFF675E8(Code_Near_Jump), 0xFFF675F4(Code_Near_Jump), 0xFFF675FB(Code_Near_Jump)
  FFF67607  3F6702            rtsd    #8, r6-r7
