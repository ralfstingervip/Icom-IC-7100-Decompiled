; ============================================================================
; Function: sub_FFF01395
; Address:  0xFFF01395 - 0xFFF013C1 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF010C5 (sub_FFF0107E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00602 (sub_FFF00602) [Code_Near_Jump]
; ============================================================================

sub_FFF01395:
  ; XREF IN: 0xFFF010C5(Code_Near_Call)
  FFF01395  5B11              movu.b  r1, r1
  FFF01397  EF3F              mov.l   r3, r15
  FFF01399  FB3214360100      mov.l   #byte_13614, r3  ; XREF OUT: 0x00013614:byte_13614
  FFF0139F  FDC115            shll    #1, r1, r5
  FFF013A2  4B53              add     r5, r3
  FFF013A4  5C35              movu.w  [r3], r5
  FFF013A6  5F24              movu.w  r2, r4
  FFF013A8  5345              and     r4, r5
  FFF013AA  E3F5              mov.l   r5, [r15]
  FFF013AC  FB42D3350100      mov.l   #byte_135D3, r4  ; XREF OUT: 0x000135D3:byte_135D3
  FFF013B2  FEC145            movu.b  [r1, r4], r5
  FFF013B5  7C15              btst    #1, r5
  FFF013B7  14                beq.s   loc_FFF013BB  ; XREF OUT: 0xFFF013BB:loc_FFF013BB
  FFF013B8  F83500            mov.w   #0, [r3]
loc_FFF013BB:
  ; XREF IN: 0xFFF013B7(Code_Near_Jump)
  FFF013BB  EFF1              mov.l   r15, r1
  FFF013BD  0445F2FF          bra.a   sub_FFF00602  ; XREF OUT: 0xFFF00602:sub_FFF00602
