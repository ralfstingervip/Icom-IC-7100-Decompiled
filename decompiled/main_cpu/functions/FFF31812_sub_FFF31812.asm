; ============================================================================
; Function: sub_FFF31812
; Address:  0xFFF31812 - 0xFFF31819 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF531B9 (sub_FFF531B9) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF31812:
  ; XREF IN: 0xFFF81ADC(Data_Offset), 0xFFF81B64(Data_Offset), 0xFFF81B84(Data_Offset)
  FFF31812  05A71902          bsr.a   sub_FFF531B9  ; XREF OUT: 0xFFF531B9:sub_FFF531B9
  FFF31816  38ADCE            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
