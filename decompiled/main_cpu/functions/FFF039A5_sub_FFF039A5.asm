; ============================================================================
; Function: sub_FFF039A5
; Address:  0xFFF039A5 - 0xFFF039D0 (size=43 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF03636 (sub_FFF0362E) [Code_Near_Call]
;   <- 0xFFF0364C (sub_FFF03660) [Code_Near_Call]
;   <- 0xFFF03984 (sub_FFF047FC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF039D0 (sub_FFF039D0) [Code_Near_Jump]
;   -> 0xFFF039D9 (sub_FFF039D9) [Code_Near_Jump]
; ============================================================================

sub_FFF039A5:
  ; XREF IN: 0xFFF03636(Code_Near_Call), 0xFFF0364C(Code_Near_Call), 0xFFF03984(Code_Near_Call)
  FFF039A5  5B11              movu.b  r1, r1
  FFF039A7  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF039AD  6101              cmp     #0, r1
  FFF039AF  17                beq.s   loc_FFF039B6  ; XREF OUT: 0xFFF039B6:loc_FFF039B6
  FFF039B0  5DF301            movu.w  2[r15], r3
  FFF039B3  6213              add     #1, r3
  FFF039B5  0E                bra.s   loc_FFF039BB  ; XREF OUT: 0xFFF039BB:loc_FFF039BB
loc_FFF039B6:
  ; XREF IN: 0xFFF039AF(Code_Near_Jump)
  FFF039B6  5DF301            movu.w  2[r15], r3
  FFF039B9  6013              sub     #1, r3
loc_FFF039BB:
  ; XREF IN: 0xFFF039B5(Code_Near_Jump)
  FFF039BB  58F1              movu.b  [r15], r1
  FFF039BD  FB223482F8FF      mov.l   #unk_FFF88234, r2  ; XREF OUT: 0xFFF88234:unk_FFF88234
  FFF039C3  FED125            movu.w  [r1, r2], r5
  FFF039C6  5F33              movu.w  r3, r3
  FFF039C8  4753              cmp     r5, r3
  FFF039CA  2A06              bgt.b   sub_FFF039D0  ; XREF OUT: 0xFFF039D0:sub_FFF039D0
  FFF039CC  D7F301            mov.w   r3, 2[r15]
  FFF039CF  0A                bra.s   sub_FFF039D9  ; XREF OUT: 0xFFF039D9:sub_FFF039D9
