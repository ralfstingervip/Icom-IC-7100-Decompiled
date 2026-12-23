; ============================================================================
; Function: sub_FFF2338B
; Address:  0xFFF2338B - 0xFFF233AA (size=31 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3920F (sub_FFF3920F) [Code_Near_Call]
;   -> 0xFFF391E0 (sub_FFF391E0) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF2338B:
  ; XREF IN: 0xFFF7F2B4(Data_Offset)
  FFF2338B  6040              sub     #4, sp
  FFF2338D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF23393  EF01              mov.l   sp, r1
  FFF23395  F5564A            btst    #6, 4Ah[r5].b
  FFF23398  16                beq.s   loc_FFF2339E  ; XREF OUT: 0xFFF2339E:loc_FFF2339E
  FFF23399  05765E01          bsr.a   sub_FFF3920F  ; XREF OUT: 0xFFF3920F:sub_FFF3920F
  FFF2339D  0D                bra.s   loc_FFF233A2  ; XREF OUT: 0xFFF233A2:loc_FFF233A2
loc_FFF2339E:
  ; XREF IN: 0xFFF23398(Code_Near_Jump)
  FFF2339E  05425E01          bsr.a   sub_FFF391E0  ; XREF OUT: 0xFFF391E0:sub_FFF391E0
loc_FFF233A2:
  ; XREF IN: 0xFFF2339D(Code_Near_Jump)
  FFF233A2  053C4001          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF233A6  5801              movu.b  4+var_4[sp], r1
  FFF233A8  6701              rtsd    #1
