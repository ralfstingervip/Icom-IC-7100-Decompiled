; ============================================================================
; Function: sub_FFF51787
; Address:  0xFFF51787 - 0xFFF517B1 (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
; ============================================================================

sub_FFF51787:
  ; XREF IN: 0xFFF517CA(Data_Offset)
  FFF51787  6080              sub     #8, sp
  FFF51789  EF15              mov.l   r1, r5
  FFF5178B  E303              mov.l   r3, 8+var_8[sp]
  FFF5178D  C303              mov.b   r3, 8+var_8[sp]
  FFF5178F  6040              sub     #4, sp
  FFF51791  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF51794  710404            add     #0Ch+var_8, sp, r4
  FFF51797  710208            add     #0Ch+var_4, sp, r2
  FFF5179A  6611              mov.l   #1, r1
  FFF5179C  EF53              mov.l   r5, r3
  FFF5179E  0510C3FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF517A2  6240              add     #4, sp
  FFF517A4  FB42A60D0000      mov.l   #byte_DA6, r4  ; XREF OUT: 0x00000DA6:byte_DA6
  FFF517AA  E10401            mov.l   8+var_4[sp], [r4]
  FFF517AD  6611              mov.l   #1, r1
  FFF517AF  6702              rtsd    #2
