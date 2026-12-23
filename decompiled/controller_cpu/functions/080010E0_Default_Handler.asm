; ============================================================================
; Function: Default_Handler
; Address:  0x080010E0 - 0x080010E2 (size=2 bytes, chunks=1)
; ============================================================================

Default_Handler:
  ; XREF IN: 0x080010E0(Code_Near_Jump), 0x08000008(Data_Offset), 0x0800000C(Data_Offset), 0x08000010(Data_Offset), 0x08000014(Data_Offset), 0x08000018(Data_Offset), 0x0800001C(Data_Offset), 0x08000020(Data_Offset), ... (+123)
  080010E0  FEE7              B       Default_Handler  ; XREF OUT: 0x080010E0:Default_Handler
