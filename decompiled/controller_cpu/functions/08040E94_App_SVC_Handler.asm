; ============================================================================
; Function: App_SVC_Handler
; Address:  0x08040E94 - 0x08040EA2 (size=14 bytes, chunks=1)
; ============================================================================

App_SVC_Handler:
  ; XREF IN: 0x0800402C(Data_Offset)
  08040E94  069A              LDR     R2, [SP,#arg_18]
  08040E96  0C4B              LDR     R3, =0x8040EA4  ; XREF OUT: 0x08040EC8:dword_8040EC8
  08040E98  12F8021C          LDRB.W  R1, [R2,#-2]
  08040E9C  53F82100          LDR.W   R0, [R3,R1,LSL#2]
  08040EA0  0047              BX      R0
