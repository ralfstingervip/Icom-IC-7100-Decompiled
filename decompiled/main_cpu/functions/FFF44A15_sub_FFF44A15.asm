; ============================================================================
; Function: sub_FFF44A15
; Address:  0xFFF44A15 - 0xFFF44A42 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A3C6 (sub_FFF4A2C6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF44A42 (sub_FFF44A42) [Code_Near_Call]
; ============================================================================

sub_FFF44A15:
  ; XREF IN: 0xFFF4A3C6(Code_Near_Call)
  FFF44A15  6E67              pushm   r6-r7
  FFF44A17  FB426E370000      mov.l   #byte_376E, r4  ; XREF OUT: 0x0000376E:byte_376E
  FFF44A1D  FF0612            sub     r1, r2, r6
  FFF44A20  F849FFFF          mov.w   #-1, [r4]
  FFF44A24  6216              add     #1, r6
  FFF44A26  EF17              mov.l   r1, r7
  FFF44A28  09                bra.s   loc_FFF44A31  ; XREF OUT: 0xFFF44A31:loc_FFF44A31
loc_FFF44A29:
  ; XREF IN: 0xFFF44A35(Code_Near_Jump)
  FFF44A29  FD3871            movu.b  [r7+], r1
  FFF44A2C  6016              sub     #1, r6
  FFF44A2E  391400            bsr.w   sub_FFF44A42  ; XREF OUT: 0xFFF44A42:sub_FFF44A42
loc_FFF44A31:
  ; XREF IN: 0xFFF44A28(Code_Near_Jump)
  FFF44A31  5F66              movu.w  r6, r6
  FFF44A33  6106              cmp     #0, r6
  FFF44A35  21F4              bne.b   loc_FFF44A29  ; XREF OUT: 0xFFF44A29:loc_FFF44A29
  FFF44A37  FB426E370000      mov.l   #byte_376E, r4  ; XREF OUT: 0x0000376E:byte_376E
  FFF44A3D  5C41              movu.w  [r4], r1
  FFF44A3F  3F6702            rtsd    #8, r6-r7
