; ============================================================================
; Function: sub_FFF516BA
; Address:  0xFFF516BA - 0xFFF516D3 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2DC36 (sub_FFF2DC36) [Code_Near_Call]
; ============================================================================

sub_FFF516BA:
  ; XREF IN: 0xFFF516ED(Data_Offset)
  FFF516BA  6040              sub     #4, sp
  FFF516BC  EF12              mov.l   r1, r2
  FFF516BE  EF01              mov.l   sp, r1
  FFF516C0  6613              mov.l   #1, r3
  FFF516C2  0574C5FD          bsr.a   sub_FFF2DC36  ; XREF OUT: 0xFFF2DC36:sub_FFF2DC36
  FFF516C6  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF516CC  E4042C            mov.l   4+var_4[sp], 0B0h[r4]
  FFF516CF  6611              mov.l   #1, r1
  FFF516D1  6701              rtsd    #1
