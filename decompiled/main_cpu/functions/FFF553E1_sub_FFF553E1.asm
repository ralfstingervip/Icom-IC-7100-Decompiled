; ============================================================================
; Function: sub_FFF553E1
; Address:  0xFFF553E1 - 0xFFF5540B (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
; ============================================================================

sub_FFF553E1:
  ; XREF IN: 0xFFF55424(Data_Offset)
  FFF553E1  6080              sub     #8, sp
  FFF553E3  EF15              mov.l   r1, r5
  FFF553E5  E303              mov.l   r3, 8+var_8[sp]
  FFF553E7  C303              mov.b   r3, 8+var_8[sp]
  FFF553E9  6040              sub     #4, sp
  FFF553EB  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF553EE  710404            add     #0Ch+var_8, sp, r4
  FFF553F1  710208            add     #0Ch+var_4, sp, r2
  FFF553F4  6601              mov.l   #0, r1
  FFF553F6  EF53              mov.l   r5, r3
  FFF553F8  05B686FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF553FC  6240              add     #4, sp
  FFF553FE  FB42EBF10000      mov.l   #byte_F1EB, r4  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF55404  E10401            mov.l   8+var_4[sp], [r4]
  FFF55407  6611              mov.l   #1, r1
  FFF55409  6702              rtsd    #2
