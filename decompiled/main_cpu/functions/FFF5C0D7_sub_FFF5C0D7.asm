; ============================================================================
; Function: sub_FFF5C0D7
; Address:  0xFFF5C0D7 - 0xFFF5C10A (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5BC30 (sub_FFF5BC09) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57BF7 (sub_FFF57BF7) [Code_Near_Call]
; ============================================================================

sub_FFF5C0D7:
  ; XREF IN: 0xFFF5BC30(Code_Near_Call)
  FFF5C0D7  6E68              pushm   r6-r8
  FFF5C0D9  5B12              movu.b  r1, r2
  FFF5C0DB  EF25              mov.l   r2, r5
  FFF5C0DD  FB429AFC0000      mov.l   #byte_FC9A, r4  ; XREF OUT: 0x0000FC9A:byte_FC9A
  FFF5C0E3  6365              mul     #6, r5
  FFF5C0E5  4B54              add     r5, r4
  FFF5C0E7  5848              movu.b  [r4], r8
  FFF5C0E9  FB12F2FE0000      mov.l   #byte_FEF2, r1  ; XREF OUT: 0x0000FEF2:byte_FEF2
  FFF5C0EF  771860EA00        mul     #0EA60h, r8
  FFF5C0F4  B04E              movu.b  1[r4], r6
  FFF5C0F6  B0C7              movu.b  2[r4], r7
  FFF5C0F8  05FFBAFF          bsr.a   sub_FFF57BF7  ; XREF OUT: 0xFFF57BF7:sub_FFF57BF7
  FFF5C0FC  6C86              shll    #8, r6
  FFF5C0FE  EF14              mov.l   r1, r4
  FFF5C100  FF2168            add     r6, r8, r1
  FFF5C103  4B71              add     r7, r1
  FFF5C105  4F41              mul     r4, r1
  FFF5C107  3F6803            rtsd    #0Ch, r6-r8
