; ============================================================================
; Function: sub_FFF2CE24
; Address:  0xFFF2CE24 - 0xFFF2CE54 (size=48 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FE78 (sub_FFF0FE5C) [Code_Near_Call]
;   <- 0xFFF204AD (sub_FFF2048A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF30DE9 (sub_FFF30DE9) [Code_Near_Call]
; ============================================================================

sub_FFF2CE24:
  ; XREF IN: 0xFFF0FE78(Code_Near_Call), 0xFFF204AD(Code_Near_Call)
  FFF2CE24  6E67              pushm   r6-r7
  FFF2CE26  FB52FDC00000      mov.l   #byte_C0FD, r5  ; XREF OUT: 0x0000C0FD:byte_C0FD
  FFF2CE2C  EF14              mov.l   r1, r4
  FFF2CE2E  6607              mov.l   #0, r7
  FFF2CE30  5851              movu.b  [r5], r1
  FFF2CE32  5B44              movu.b  r4, r4
  FFF2CE34  6633              mov.l   #3, r3
  FFF2CE36  EF72              mov.l   r7, r2
  FFF2CE38  EF16              mov.l   r1, r6
  FFF2CE3A  052FDFFE          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF2CE3E  4716              cmp     r1, r6
  FFF2CE40  200F              beq.b   loc_FFF2CE4F  ; XREF OUT: 0xFFF2CE4F:loc_FFF2CE4F
  FFF2CE42  FB52FDC00000      mov.l   #byte_C0FD, r5  ; XREF OUT: 0x0000C0FD:byte_C0FD
  FFF2CE48  C351              mov.b   r1, [r5]
  FFF2CE4A  399F3F            bsr.w   sub_FFF30DE9  ; XREF OUT: 0xFFF30DE9:sub_FFF30DE9
  FFF2CE4D  6617              mov.l   #1, r7
loc_FFF2CE4F:
  ; XREF IN: 0xFFF2CE40(Code_Near_Jump)
  FFF2CE4F  EF71              mov.l   r7, r1
  FFF2CE51  3F6702            rtsd    #8, r6-r7
