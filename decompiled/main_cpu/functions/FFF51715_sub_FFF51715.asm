; ============================================================================
; Function: sub_FFF51715
; Address:  0xFFF51715 - 0xFFF5173F (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
; ============================================================================

sub_FFF51715:
  ; XREF IN: 0xFFF51758(Data_Offset)
  FFF51715  6080              sub     #8, sp
  FFF51717  EF15              mov.l   r1, r5
  FFF51719  E303              mov.l   r3, 8+var_8[sp]
  FFF5171B  C303              mov.b   r3, 8+var_8[sp]
  FFF5171D  6040              sub     #4, sp
  FFF5171F  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF51722  710404            add     #0Ch+var_8, sp, r4
  FFF51725  710208            add     #0Ch+var_4, sp, r2
  FFF51728  6601              mov.l   #0, r1
  FFF5172A  EF53              mov.l   r5, r3
  FFF5172C  0582C3FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF51730  6240              add     #4, sp
  FFF51732  FB42A20D0000      mov.l   #byte_DA2, r4  ; XREF OUT: 0x00000DA2:byte_DA2
  FFF51738  E10401            mov.l   8+var_4[sp], [r4]
  FFF5173B  6611              mov.l   #1, r1
  FFF5173D  6702              rtsd    #2
