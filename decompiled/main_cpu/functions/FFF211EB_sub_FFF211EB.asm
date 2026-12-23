; ============================================================================
; Function: sub_FFF211EB
; Address:  0xFFF211EB - 0xFFF21200 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
; ============================================================================

sub_FFF211EB:
  ; XREF IN: 0xFFF7F2C4(Data_Offset)
  FFF211EB  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF211F1  F84408            mov.b   #8, [r4]
  FFF211F4  754264            mov.l   #64h, r2 ; 'd'
  FFF211F7  6651              mov.l   #5, r1
  FFF211F9  05E63C00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF211FD  6621              mov.l   #2, r1
  FFF211FF  02                rts
