; ============================================================================
; Function: sub_FFF317D7
; Address:  0xFFF317D7 - 0xFFF317DE (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF540CC (sub_FFF540CC) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF317D7:
  ; XREF IN: 0xFFF81BCC(Data_Offset)
  FFF317D7  05F52802          bsr.a   sub_FFF540CC  ; XREF OUT: 0xFFF540CC:sub_FFF540CC
  FFF317DB  38E8CE            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
