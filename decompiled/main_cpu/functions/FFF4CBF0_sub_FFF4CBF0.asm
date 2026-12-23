; ============================================================================
; Function: sub_FFF4CBF0
; Address:  0xFFF4CBF0 - 0xFFF4CC5A (size=106 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF20228 (sub_FFF201D5) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4DA8B (sub_FFF4DA8B) [Code_Near_Call]
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Call]
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF50991 (sub_FFF50991) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Jump]
; ============================================================================

sub_FFF4CBF0:
  ; XREF IN: 0xFFF20228(Code_Near_Call)
  FFF4CBF0  6E69              pushm   r6-r9
  FFF4CBF2  EF19              mov.l   r1, r9
  FFF4CBF4  39970E            bsr.w   sub_FFF4DA8B  ; XREF OUT: 0xFFF4DA8B:sub_FFF4DA8B
  FFF4CBF7  6101              cmp     #0, r1
  FFF4CBF9  12                beq.s   loc_FFF4CC03  ; XREF OUT: 0xFFF4CC03:loc_FFF4CC03
  FFF4CBFA  6602              mov.l   #0, r2
  FFF4CBFC  6611              mov.l   #1, r1
  FFF4CBFE  39CB0E            bsr.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
  FFF4CC01  2E4B              bra.b   loc_FFF4CC4C  ; XREF OUT: 0xFFF4CC4C:loc_FFF4CC4C
loc_FFF4CC03:
  ; XREF IN: 0xFFF4CBF9(Code_Near_Jump)
  FFF4CC03  05ACA500          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4CC07  6101              cmp     #0, r1
  FFF4CC09  1A                bne.s   loc_FFF4CC13  ; XREF OUT: 0xFFF4CC13:loc_FFF4CC13
  FFF4CC0A  6611              mov.l   #1, r1
  FFF4CC0C  FB6272DBF4FF      mov.l   #sub_FFF4DB72, r6  ; XREF OUT: 0xFFF4DB72:sub_FFF4DB72
  FFF4CC12  09                bra.s   loc_FFF4CC1B  ; XREF OUT: 0xFFF4CC1B:loc_FFF4CC1B
loc_FFF4CC13:
  ; XREF IN: 0xFFF4CC09(Code_Near_Jump)
  FFF4CC13  6621              mov.l   #2, r1
  FFF4CC15  FB62B2DBF4FF      mov.l   #sub_FFF4DBB2, r6  ; XREF OUT: 0xFFF4DBB2:sub_FFF4DBB2
loc_FFF4CC1B:
  ; XREF IN: 0xFFF4CC12(Code_Near_Jump)
  FFF4CC1B  05763D00          bsr.a   sub_FFF50991  ; XREF OUT: 0xFFF50991:sub_FFF50991
  FFF4CC1F  054D4800          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF4CC23  EF17              mov.l   r1, r7
  FFF4CC25  EF18              mov.l   r1, r8
  FFF4CC27  5B99              movu.b  r9, r9
loc_FFF4CC29:
  ; XREF IN: 0xFFF4CC4A(Code_Near_Jump)
  FFF4CC29  754318            mov.l   #18h, r3
  FFF4CC2C  6602              mov.l   #0, r2
  FFF4CC2E  EF71              mov.l   r7, r1
  FFF4CC30  EF94              mov.l   r9, r4
  FFF4CC32  056EE1FC          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF4CC36  EF17              mov.l   r1, r7
  FFF4CC38  5B11              movu.b  r1, r1
  FFF4CC3A  7F16              jsr     r6
  FFF4CC3C  6101              cmp     #0, r1
  FFF4CC3E  1A                bne.s   loc_FFF4CC48  ; XREF OUT: 0xFFF4CC48:loc_FFF4CC48
  FFF4CC3F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4CC45  F054              bset    #4, [r5].b
  FFF4CC47  0D                bra.s   loc_FFF4CC4C  ; XREF OUT: 0xFFF4CC4C:loc_FFF4CC4C
loc_FFF4CC48:
  ; XREF IN: 0xFFF4CC3E(Code_Near_Jump)
  FFF4CC48  4787              cmp     r8, r7
  FFF4CC4A  21DF              bne.b   loc_FFF4CC29  ; XREF OUT: 0xFFF4CC29:loc_FFF4CC29
loc_FFF4CC4C:
  ; XREF IN: 0xFFF4CC01(Code_Near_Jump), 0xFFF4CC47(Code_Near_Jump)
  FFF4CC4C  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4CC52  B959              movu.w  0Ah[r5], r1
  FFF4CC54  6F69              popm    r6-r9
  FFF4CC56  0464BBFD          bra.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
