; ============================================================================
; Function: sub_FFF5C10A
; Address:  0xFFF5C10A - 0xFFF5C13E (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5BC37 (sub_FFF5BC09) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57C08 (sub_FFF57C08) [Code_Near_Call]
; ============================================================================

sub_FFF5C10A:
  ; XREF IN: 0xFFF5BC37(Code_Near_Call)
  FFF5C10A  6E68              pushm   r6-r8
  FFF5C10C  5B12              movu.b  r1, r2
  FFF5C10E  EF25              mov.l   r2, r5
  FFF5C110  FB429AFC0000      mov.l   #byte_FC9A, r4  ; XREF OUT: 0x0000FC9A:byte_FC9A
  FFF5C116  6365              mul     #6, r5
  FFF5C118  4B54              add     r5, r4
  FFF5C11A  594803            movu.b  3[r4], r8
  FFF5C11D  FB12F2FE0000      mov.l   #byte_FEF2, r1  ; XREF OUT: 0x0000FEF2:byte_FEF2
  FFF5C123  771860EA00        mul     #0EA60h, r8
  FFF5C128  B146              movu.b  4[r4], r6
  FFF5C12A  B14F              movu.b  5[r4], r7
  FFF5C12C  05DCBAFF          bsr.a   sub_FFF57C08  ; XREF OUT: 0xFFF57C08:sub_FFF57C08
  FFF5C130  6C86              shll    #8, r6
  FFF5C132  EF14              mov.l   r1, r4
  FFF5C134  FF2168            add     r6, r8, r1
  FFF5C137  4B71              add     r7, r1
  FFF5C139  4F41              mul     r4, r1
  FFF5C13B  3F6803            rtsd    #0Ch, r6-r8
