; ============================================================================
; Function: sub_FFF341EE
; Address:  0xFFF341EE - 0xFFF341F6 (size=8 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4CC77 (sub_FFF4CC77) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Jump]
; ============================================================================

sub_FFF341EE:
  ; XREF IN: 0xFFF7FC90(Data_Offset)
  FFF341EE  05898A01          bsr.a   sub_FFF4CC77  ; XREF OUT: 0xFFF4CC77:sub_FFF4CC77
  FFF341F2  04E48000          bra.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
