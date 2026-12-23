; ============================================================================
; Function: sub_FFF55454
; Address:  0xFFF55454 - 0xFFF5547E (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
; ============================================================================

sub_FFF55454:
  ; XREF IN: 0xFFF55497(Data_Offset)
  FFF55454  6080              sub     #8, sp
  FFF55456  EF15              mov.l   r1, r5
  FFF55458  E303              mov.l   r3, 8+var_8[sp]
  FFF5545A  C303              mov.b   r3, 8+var_8[sp]
  FFF5545C  6040              sub     #4, sp
  FFF5545E  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF55461  710404            add     #0Ch+var_8, sp, r4
  FFF55464  710208            add     #0Ch+var_4, sp, r2
  FFF55467  6611              mov.l   #1, r1
  FFF55469  EF53              mov.l   r5, r3
  FFF5546B  054386FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF5546F  6240              add     #4, sp
  FFF55471  FB42EFF10000      mov.l   #byte_F1EF, r4  ; XREF OUT: 0x0000F1EF:byte_F1EF
  FFF55477  E10401            mov.l   8+var_4[sp], [r4]
  FFF5547A  6611              mov.l   #1, r1
  FFF5547C  6702              rtsd    #2
