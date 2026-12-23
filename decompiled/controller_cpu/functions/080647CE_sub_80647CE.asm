; ============================================================================
; Function: sub_80647CE
; Address:  0x080647CE - 0x080647F2 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x08066B74 (sub_8066AB6) [Code_Near_Call]
; Callees (2):
;   -> 0x080409A8 (sub_80409A8) [Code_Near_Call]
;   -> 0x0800151A (sub_800151A) [Code_Near_Call]
; ============================================================================

sub_80647CE:
  ; XREF IN: 0x08066B74(Code_Near_Call)
  080647CE  1248              LDR     R0, =byte_200017B4  ; XREF OUT: 0x08064818:off_8064818, 0x200017B4:byte_200017B4
  080647D0  0078              LDRB    R0, [R0]  ; XREF OUT: 0x200017B4:byte_200017B4
  080647D2  0128              CMP     R0, #1
  080647D4  00D0              BEQ     loc_80647D8  ; XREF OUT: 0x080647D8:loc_80647D8
  080647D6  7047              BX      LR
loc_80647D8:
  ; XREF IN: 0x080647D4(Code_Near_Jump)
  080647D8  00B5              PUSH    {LR}
  080647DA  89B0              SUB     SP, SP, #0x24 ; '$'
loc_80647DC:
  ; XREF IN: 0x080647E8(Code_Near_Jump), 0x080647EC(Code_Near_Jump)
  080647DC  00A9              ADD     R1, SP, #0x28+var_28
  080647DE  0A20              MOVS    R0, #0xA
  080647E0  DCF7E2F8          BL      sub_80409A8  ; XREF OUT: 0x080409A8:sub_80409A8
  080647E4  0098              LDR     R0, [SP,#0x28+var_28]
  080647E6  0128              CMP     R0, #1
  080647E8  F8D0              BEQ     loc_80647DC  ; XREF OUT: 0x080647DC:loc_80647DC
  080647EA  0228              CMP     R0, #2
  080647EC  F6D0              BEQ     loc_80647DC  ; XREF OUT: 0x080647DC:loc_80647DC
  080647EE  9CF794FE          BL      sub_800151A  ; XREF OUT: 0x0800151A:sub_800151A
