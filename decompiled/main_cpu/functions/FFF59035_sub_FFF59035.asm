; ============================================================================
; Function: sub_FFF59035
; Address:  0xFFF59035 - 0xFFF5906F (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50E2E (sub_FFF50E1C) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF595AA (sub_FFF595AA) [Code_Near_Call]
;   -> 0xFFF5945E (sub_FFF5945E) [Code_Near_Call]
;   -> 0xFFF57360 (sub_FFF57360) [Code_Near_Call]
;   -> 0xFFF57661 (sub_FFF57661) [Code_Near_Call]
; ============================================================================

sub_FFF59035:
  ; XREF IN: 0xFFF50E2E(Code_Near_Call)
  FFF59035  6E67              pushm   r6-r7
  FFF59037  5F17              movu.w  r1, r7
  FFF59039  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF5903F  FDC174            shll    #1, r7, r4
  FFF59042  4B45              add     r4, r5
  FFF59044  B85E              movu.w  2[r5], r6
  FFF59046  EF71              mov.l   r7, r1
  FFF59048  396205            bsr.w   sub_FFF595AA  ; XREF OUT: 0xFFF595AA:sub_FFF595AA
  FFF5904B  EF61              mov.l   r6, r1
  FFF5904D  391104            bsr.w   sub_FFF5945E  ; XREF OUT: 0xFFF5945E:sub_FFF5945E
  FFF59050  EF71              mov.l   r7, r1
  FFF59052  050EE3FF          bsr.a   sub_FFF57360  ; XREF OUT: 0xFFF57360:sub_FFF57360
  FFF59056  EF71              mov.l   r7, r1
  FFF59058  0509E6FF          bsr.a   sub_FFF57661  ; XREF OUT: 0xFFF57661:sub_FFF57661
  FFF5905C  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF59062  5C45              movu.w  [r4], r5
  FFF59064  FB426A430000      mov.l   #byte_436A, r4  ; XREF OUT: 0x0000436A:byte_436A
  FFF5906A  D345              mov.w   r5, [r4]
  FFF5906C  3F6702            rtsd    #8, r6-r7
