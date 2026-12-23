; ============================================================================
; Function: sub_8045078
; Address:  0x08045078 - 0x08045096 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0x08067144 (App_SysTick_Handler) [Code_Near_Call]
; Callees (2):
;   -> 0x08033646 (sub_8033646) [Code_Near_Call]
;   -> 0x08044E3A (sub_8044E3A) [Code_Near_Jump]
; ============================================================================

sub_8045078:
  ; XREF IN: 0x08067144(Code_Near_Call), 0x08067150(Data_Offset)
  08045078  80B5              PUSH    {R7,LR}
  0804507A  1248              LDR     R0, =SYST_CSR  ; XREF OUT: 0x080450C4:off_80450C4, 0xE000E010:SYST_CSR
  0804507C  0068              LDR     R0, [R0]  ; XREF OUT: 0xE000E010:SYST_CSR
  0804507E  C003              LSLS    R0, R0, #0xF
  08045080  48BF              IT MI
  08045082  EEF7E0FA          BLMI    sub_8033646  ; XREF OUT: 0x08033646:sub_8033646
  08045086  1048              LDR     R0, =word_20001FAA  ; XREF OUT: 0x080450C8:off_80450C8, 0x20001FAA:word_20001FAA
  08045088  0188              LDRH    R1, [R0]  ; XREF OUT: 0x20001FAA:word_20001FAA
  0804508A  491C              ADDS    R1, R1, #1
  0804508C  0180              STRH    R1, [R0]  ; XREF OUT: 0x20001FAA:word_20001FAA
  0804508E  BDE80140          POP.W   {R0,LR}
  08045092  FFF7D2BE          B.W     sub_8044E3A  ; XREF OUT: 0x08044E3A:sub_8044E3A
