; ============================================================================
; Function: sub_FFF0A708
; Address:  0xFFF0A708 - 0xFFF0A716 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF0A708:
  ; XREF IN: 0xFFF7D70C(Data_Offset), 0xFFF7D82C(Data_Offset), 0xFFF7D9CC(Data_Offset), 0xFFF7D9DC(Data_Offset), 0xFFF7DA3C(Data_Offset)
  FFF0A708  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A70E  F457              btst    #7, [r5].b
  FFF0A710  FCDB52            scgeu.l r5
  FFF0A713  EF51              mov.l   r5, r1
  FFF0A715  02                rts
