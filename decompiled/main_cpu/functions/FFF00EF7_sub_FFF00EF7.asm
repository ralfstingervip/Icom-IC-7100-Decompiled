; ============================================================================
; Function: sub_FFF00EF7
; Address:  0xFFF00EF7 - 0xFFF00F25 (size=46 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF014CA (sub_FFF014CA) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF00EF7:
  ; XREF IN: 0xFFF00636(Data_Offset)
  FFF00EF7  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00EFD  5852              movu.b  [r5], r2
  FFF00EFF  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00F05  7125FF            add     #-1, r2, r5
  FFF00F08  6C25              shll    #2, r5
  FFF00F0A  4B54              add     r5, r4
  FFF00F0C  E341              mov.l   r1, [r4]
  FFF00F0E  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00F14  6614              mov.l   #1, r4
  FFF00F16  FE0254            mov.b   r4, [r2, r5]
  FFF00F19  EC11              mov.l   [r1], r1
  FFF00F1B  5B11              movu.b  r1, r1
  FFF00F1D  05AD0500          bsr.a   sub_FFF014CA  ; XREF OUT: 0xFFF014CA:sub_FFF014CA
  FFF00F21  04AAFAFF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
