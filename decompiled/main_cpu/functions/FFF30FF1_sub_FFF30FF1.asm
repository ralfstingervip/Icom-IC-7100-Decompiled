; ============================================================================
; Function: sub_FFF30FF1
; Address:  0xFFF30FF1 - 0xFFF3104F (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF310AF (sub_FFF3104F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Jump]
; ============================================================================

sub_FFF30FF1:
  ; XREF IN: 0xFFF310AF(Code_Near_Call)
  FFF30FF1  6E6C              pushm   r6-r12
  FFF30FF3  5B33              movu.b  r3, r3
  FFF30FF5  EF27              mov.l   r2, r7
  FFF30FF7  EF19              mov.l   r1, r9
  FFF30FF9  EF4C              mov.l   r4, r12
  FFF30FFB  6635              mov.l   #3, r5
  FFF30FFD  6103              cmp     #0, r3
  FFF30FFF  1B                bne.s   loc_FFF31002  ; XREF OUT: 0xFFF31002:loc_FFF31002
  FFF31000  6625              mov.l   #2, r5
loc_FFF31002:
  ; XREF IN: 0xFFF30FFF(Code_Near_Jump)
  FFF31002  6606              mov.l   #0, r6
  FFF31004  EF68              mov.l   r6, r8
  FFF31006  EF5B              mov.l   r5, r11
  FFF31008  715AFF            add     #-1, r5, r10
  FFF3100B  2E23              bra.b   loc_FFF3102E  ; XREF OUT: 0xFFF3102E:loc_FFF3102E
loc_FFF3100D:
  ; XREF IN: 0xFFF31030(Code_Near_Jump)
  FFF3100D  5B66              movu.b  r6, r6
  FFF3100F  EF72              mov.l   r7, r2
  FFF31011  FF2196            add     r9, r6, r1
  FFF31014  6613              mov.l   #1, r3
  FFF31016  05BC9CFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF3101A  6226              add     #2, r6
  FFF3101C  47A8              cmp     r10, r8
  FFF3101E  200C              beq.b   loc_FFF3102A  ; XREF OUT: 0xFFF3102A:loc_FFF3102A
  FFF31020  5B66              movu.b  r6, r6
  FFF31022  75453A            mov.l   #3Ah, r5 ; ':'
  FFF31025  FE0695            mov.b   r5, [r6, r9]
  FFF31028  6216              add     #1, r6
loc_FFF3102A:
  ; XREF IN: 0xFFF3101E(Code_Near_Jump)
  FFF3102A  6218              add     #1, r8
  FFF3102C  6217              add     #1, r7
loc_FFF3102E:
  ; XREF IN: 0xFFF3100B(Code_Near_Jump)
  FFF3102E  47B8              cmp     r11, r8
  FFF31030  29DD              blt.b   loc_FFF3100D  ; XREF OUT: 0xFFF3100D:loc_FFF3100D
  FFF31032  5BCC              movu.b  r12, r12
  FFF31034  610C              cmp     #0, r12
  FFF31036  12                beq.s   loc_FFF31040  ; XREF OUT: 0xFFF31040:loc_FFF31040
  FFF31037  5895              movu.b  [r9], r5
  FFF31039  755530            cmp     #30h, r5 ; '0'
  FFF3103C  1C                bne.s   loc_FFF31040  ; XREF OUT: 0xFFF31040:loc_FFF31040
  FFF3103D  F89420            mov.b   #20h, [r9] ; ' '
loc_FFF31040:
  ; XREF IN: 0xFFF31036(Code_Near_Jump), 0xFFF3103C(Code_Near_Jump)
  FFF31040  66F4              mov.l   #0Fh, r4
  FFF31042  754330            mov.l   #30h, r3 ; '0'
  FFF31045  EF91              mov.l   r9, r1
  FFF31047  5B62              movu.b  r6, r2
  FFF31049  6F6C              popm    r6-r12
  FFF3104B  040870FF          bra.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
