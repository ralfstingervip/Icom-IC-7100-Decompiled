; ============================================================================
; Function: sub_FFF0B675
; Address:  0xFFF0B675 - 0xFFF0B68C (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0AA8C (sub_FFF0AA8C) [Code_Near_Jump]
; ============================================================================

sub_FFF0B675:
  ; XREF IN: 0xFFF7DC28(Data_Offset)
  FFF0B675  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B67B  B25A              movu.b  9[r5], r2
  FFF0B67D  F55005            btst    #0, 5[r5].b
  FFF0B680  FCDB42            scgeu.l r4
  FFF0B683  F55706            btst    #7, 6[r5].b
  FFF0B686  FCDB32            scgeu.l r3
  FFF0B689  3803F4            bra.w   sub_FFF0AA8C  ; XREF OUT: 0xFFF0AA8C:sub_FFF0AA8C
