; ============================================================================
; Function: sub_80024CC
; Address:  0x080024CC - 0x080024E2 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x08002514 (Boot_Reset_Handler) [Code_Near_Call]
; Callees (3):
;   -> 0x080024E2 (sub_80024E2) [Code_Near_Call]
;   -> 0x080015B8 (sub_80015B8) [Code_Near_Call]
;   -> 0x080024E6 (sub_80024E6) [Code_Near_Call]
; ============================================================================

sub_80024CC:
  ; XREF IN: 0x08002514(Code_Near_Call)
  080024CC  00F009F8          BL      sub_80024E2  ; XREF OUT: 0x080024E2:sub_80024E2
  080024D0  0028              CMP     R0, #0
  080024D2  01D0              BEQ     loc_80024D8  ; XREF OUT: 0x080024D8:loc_80024D8
  080024D4  C046              NOP
  080024D6  C046              NOP
loc_80024D8:
  ; XREF IN: 0x080024D2(Code_Near_Jump)
  080024D8  0020              MOVS    R0, #0
  080024DA  FFF76DF8          BL      sub_80015B8  ; XREF OUT: 0x080015B8:sub_80015B8
  080024DE  00F002F8          BL      sub_80024E6  ; XREF OUT: 0x080024E6:sub_80024E6
