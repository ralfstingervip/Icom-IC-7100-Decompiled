; ============================================================================
; Function: sub_FFF54024
; Address:  0xFFF54024 - 0xFFF5406F (size=75 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF53615 (sub_FFF535CF) [Code_Near_Call]
;   <- 0xFFF5362A (sub_FFF5361D) [Code_Near_Call]
;   <- 0xFFF5372B (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF538A3 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF53A0C (sub_FFF53958) [Code_Near_Call]
;   <- 0xFFF53AC6 (sub_FFF53AA8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5AEB1 (sub_FFF5AEB1) [Code_Near_Call]
; ============================================================================

sub_FFF54024:
  ; XREF IN: 0xFFF53615(Code_Near_Call), 0xFFF5362A(Code_Near_Call), 0xFFF5372B(Code_Near_Call), 0xFFF538A3(Code_Near_Call), 0xFFF53A0C(Code_Near_Call), 0xFFF53AC6(Code_Near_Call)
  FFF54024  6E6A              pushm   r6-r10
  FFF54026  EF19              mov.l   r1, r9
  FFF54028  6607              mov.l   #0, r7
  FFF5402A  5B2A              movu.b  r2, r10
loc_FFF5402C:
  ; XREF IN: 0xFFF5406A(Code_Near_Jump)
  FFF5402C  6606              mov.l   #0, r6
  FFF5402E  6608              mov.l   #0, r8
loc_FFF54030:
  ; XREF IN: 0xFFF54064(Code_Near_Jump)
  FFF54030  5B77              movu.b  r7, r7
  FFF54032  FB32ECEB0000      mov.l   #byte_EBEC, r3  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF54038  4437              cmp     [r3], r7
  FFF5403A  2B0A              ble.b   loc_FFF54044  ; XREF OUT: 0xFFF54044:loc_FFF54044
  FFF5403C  7545FF            mov.l   #-1, r5
  FFF5403F  FE0695            mov.b   r5, [r6, r9]
  FFF54042  2E18              bra.b   loc_FFF5405A  ; XREF OUT: 0xFFF5405A:loc_FFF5405A
loc_FFF54044:
  ; XREF IN: 0xFFF5403A(Code_Near_Jump)
  FFF54044  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF5404A  4B74              add     r7, r4
  FFF5404C  5A41AD07          movu.b  7ADh[r4], r1
  FFF54050  05616E00          bsr.a   sub_FFF5AEB1  ; XREF OUT: 0xFFF5AEB1:sub_FFF5AEB1
  FFF54054  6101              cmp     #0, r1
  FFF54056  12                beq.s   loc_FFF54060  ; XREF OUT: 0xFFF54060:loc_FFF54060
  FFF54057  FE0697            mov.b   r7, [r6, r9]
loc_FFF5405A:
  ; XREF IN: 0xFFF54042(Code_Near_Jump)
  FFF5405A  6216              add     #1, r6
  FFF5405C  5B66              movu.b  r6, r6
  FFF5405E  EF68              mov.l   r6, r8
loc_FFF54060:
  ; XREF IN: 0xFFF54056(Code_Near_Jump)
  FFF54060  6217              add     #1, r7
  FFF54062  6148              cmp     #4, r8
  FFF54064  29CC              blt.b   loc_FFF54030  ; XREF OUT: 0xFFF54030:loc_FFF54030
  FFF54066  5B77              movu.b  r7, r7
  FFF54068  47A7              cmp     r10, r7
  FFF5406A  2BC2              ble.b   loc_FFF5402C  ; XREF OUT: 0xFFF5402C:loc_FFF5402C
  FFF5406C  3F6A05            rtsd    #14h, r6-r10
