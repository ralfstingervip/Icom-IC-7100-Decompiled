; ============================================================================
; Function: sub_FFF16F66
; Address:  0xFFF16F66 - 0xFFF16F90 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23D69 (sub_FFF23D59) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF16F66:
  ; XREF IN: 0xFFF23D69(Code_Near_Call)
  FFF16F66  7EA6              push.l  r6
  FFF16F68  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF16F6E  5945FE            movu.b  0FEh[r4], r5
  FFF16F71  6105              cmp     #0, r5
  FFF16F73  1D                bne.s   loc_FFF16F78  ; XREF OUT: 0xFFF16F78:loc_FFF16F78
  FFF16F74  F944FE01          mov.b   #1, 0FEh[r4]
loc_FFF16F78:
  ; XREF IN: 0xFFF16F73(Code_Near_Jump)
  FFF16F78  5945FD            movu.b  0FDh[r4], r5
  FFF16F7B  6616              mov.l   #1, r6
  FFF16F7D  6105              cmp     #0, r5
  FFF16F7F  10                beq.s   loc_FFF16F87  ; XREF OUT: 0xFFF16F87:loc_FFF16F87
  FFF16F80  6015              sub     #1, r5
  FFF16F82  C745FD            mov.b   r5, 0FDh[r4]
  FFF16F85  6606              mov.l   #0, r6
loc_FFF16F87:
  ; XREF IN: 0xFFF16F7F(Code_Near_Jump)
  FFF16F87  05816E03          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16F8B  EF61              mov.l   r6, r1
  FFF16F8D  3F6601            rtsd    #4, r6-r6
