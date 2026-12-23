; ============================================================================
; Function: sub_FFF03CDF
; Address:  0xFFF03CDF - 0xFFF03CE4 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03CDF:
  ; XREF IN: 0xFFF7CFA8(Data_Offset), 0xFFF7CFB0(Data_Offset), 0xFFF7CFB4(Data_Offset), 0xFFF7CFBC(Data_Offset), 0xFFF7CFC4(Data_Offset), 0xFFF7CFEC(Data_Offset), 0xFFF7D008(Data_Offset), 0xFFF7D010(Data_Offset), ... (+2)
  FFF03CDF  6611              mov.l   #1, r1
  FFF03CE1  381B0B            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
