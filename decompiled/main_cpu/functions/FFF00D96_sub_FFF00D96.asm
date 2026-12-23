; ============================================================================
; Function: sub_FFF00D96
; Address:  0xFFF00D96 - 0xFFF00DB4 (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0143F (sub_FFF0143F) [Code_Near_Call]
;   -> 0xFFF0143F (sub_FFF0143F) [Code_Near_Jump]
; ============================================================================

sub_FFF00D96:
  ; XREF IN: 0xFFF00701(Data_Offset)
  FFF00D96  7EA6              push.l  r6
  FFF00D98  5B16              movu.b  r1, r6
  FFF00D9A  FB12C4340100      mov.l   #byte_134C4, r1  ; XREF OUT: 0x000134C4:byte_134C4
  FFF00DA0  EF62              mov.l   r6, r2
  FFF00DA2  059D0600          bsr.a   sub_FFF0143F  ; XREF OUT: 0xFFF0143F:sub_FFF0143F
  FFF00DA6  FB12CC340100      mov.l   #byte_134CC, r1  ; XREF OUT: 0x000134CC:byte_134CC
  FFF00DAC  EF62              mov.l   r6, r2
  FFF00DAE  7EB6              pop     r6
  FFF00DB0  048F0600          bra.a   sub_FFF0143F  ; XREF OUT: 0xFFF0143F:sub_FFF0143F
