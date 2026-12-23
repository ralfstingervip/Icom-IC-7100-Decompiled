; ============================================================================
; Function: sub_FFF317DE
; Address:  0xFFF317DE - 0xFFF317E5 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF56724 (sub_FFF56724) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF317DE:
  ; XREF IN: 0xFFF81AD4(Data_Offset), 0xFFF81AF4(Data_Offset), 0xFFF81B5C(Data_Offset)
  FFF317DE  05464F02          bsr.a   sub_FFF56724  ; XREF OUT: 0xFFF56724:sub_FFF56724
  FFF317E2  38E1CE            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
