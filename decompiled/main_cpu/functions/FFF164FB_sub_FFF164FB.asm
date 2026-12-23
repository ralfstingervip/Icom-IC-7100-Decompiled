; ============================================================================
; Function: sub_FFF164FB
; Address:  0xFFF164FB - 0xFFF1653F (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF23F0B (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF24131 (sub_FFF24104) [Code_Near_Call]
; ============================================================================

sub_FFF164FB:
  ; XREF IN: 0xFFF23F0B(Code_Near_Call), 0xFFF24131(Code_Near_Call)
  FFF164FB  7EA6              push.l  r6
  FFF164FD  FB62E0050000      mov.l   #byte_5E0, r6  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16503  B162              movu.b  4[r6], r2
  FFF16505  EC6F              mov.l   [r6], r15
  FFF16507  FF23F2            add     r15, r2, r3
  FFF1650A  5B14              movu.b  r1, r4
  FFF1650C  6611              mov.l   #1, r1
  FFF1650E  6013              sub     #1, r3
  FFF16510  755411            cmp     #11h, r4
  FFF16513  211A              bne.b   loc_FFF1652D  ; XREF OUT: 0xFFF1652D:loc_FFF1652D
  FFF16515  5835              movu.b  [r3], r5
  FFF16517  755520            cmp     #20h, r5 ; ' '
  FFF1651A  2122              bne.b   loc_FFF1653C  ; XREF OUT: 0xFFF1653C:loc_FFF1653C
  FFF1651C  FD3C35            movu.b  [-r3], r5
  FFF1651F  755520            cmp     #20h, r5 ; ' '
  FFF16522  211A              bne.b   loc_FFF1653C  ; XREF OUT: 0xFFF1653C:loc_FFF1653C
  FFF16524  6012              sub     #1, r2
  FFF16526  456205            cmp     5[r6], r2
  FFF16529  210E              bne.b   loc_FFF16537  ; XREF OUT: 0xFFF16537:loc_FFF16537
  FFF1652B  2E11              bra.b   loc_FFF1653C  ; XREF OUT: 0xFFF1653C:loc_FFF1653C
loc_FFF1652D:
  ; XREF IN: 0xFFF16513(Code_Near_Jump)
  FFF1652D  755410            cmp     #10h, r4
  FFF16530  1A                bne.s   loc_FFF1653A  ; XREF OUT: 0xFFF1653A:loc_FFF1653A
  FFF16531  5835              movu.b  [r3], r5
  FFF16533  755520            cmp     #20h, r5 ; ' '
  FFF16536  1E                bne.s   loc_FFF1653C  ; XREF OUT: 0xFFF1653C:loc_FFF1653C
loc_FFF16537:
  ; XREF IN: 0xFFF16529(Code_Near_Jump)
  FFF16537  6601              mov.l   #0, r1
  FFF16539  0B                bra.s   loc_FFF1653C  ; XREF OUT: 0xFFF1653C:loc_FFF1653C
loc_FFF1653A:
  ; XREF IN: 0xFFF16530(Code_Near_Jump)
  FFF1653A  6621              mov.l   #2, r1
loc_FFF1653C:
  ; XREF IN: 0xFFF1651A(Code_Near_Jump), 0xFFF16522(Code_Near_Jump), 0xFFF1652B(Code_Near_Jump), 0xFFF16536(Code_Near_Jump), 0xFFF16539(Code_Near_Jump)
  FFF1653C  3F6601            rtsd    #4, r6-r6
