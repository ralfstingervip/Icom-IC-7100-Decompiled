; ============================================================================
; Function: sub_FFF389C1
; Address:  0xFFF389C1 - 0xFFF389C8 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF512AF (sub_FFF512AF) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF389C1:
  ; XREF IN: 0xFFF389D8(Data_Offset)
  FFF389C1  05EE8801          bsr.a   sub_FFF512AF  ; XREF OUT: 0xFFF512AF:sub_FFF512AF
  FFF389C5  3819EA            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
