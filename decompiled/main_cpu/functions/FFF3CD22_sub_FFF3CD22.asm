; ============================================================================
; Function: sub_FFF3CD22
; Address:  0xFFF3CD22 - 0xFFF3CD32 (size=16 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5B197 (sub_FFF5B197) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Jump]
; ============================================================================

sub_FFF3CD22:
  ; XREF IN: 0xFFF83050(Data_Offset), 0xFFF83070(Data_Offset)
  FFF3CD22  FB5250C30000      mov.l   #byte_C350, r5  ; XREF OUT: 0x0000C350:byte_C350
  FFF3CD28  5C51              movu.w  [r5], r1
  FFF3CD2A  056DE401          bsr.a   sub_FFF5B197  ; XREF OUT: 0xFFF5B197:sub_FFF5B197
  FFF3CD2E  04ED7F01          bra.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
