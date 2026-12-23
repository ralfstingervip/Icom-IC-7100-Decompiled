; ============================================================================
; Function: sub_800151A
; Address:  0x0800151A - 0x0800157A (size=96 bytes, chunks=1)
; Callers (2):
;   <- 0x08001636 (sub_80015B8) [Code_Near_Call]
;   <- 0x080647EE (sub_80647CE) [Code_Near_Call]
; Callees (4):
;   -> 0x08001174 (sub_8001174) [Code_Near_Call]
;   -> 0x08001A9C (sub_8001A9C) [Code_Near_Call]
;   -> 0x08001348 (sub_8001348) [Code_Near_Call]
;   -> 0x08001152 (sub_8001152) [Code_Near_Call]
; ============================================================================

sub_800151A:
  ; XREF IN: 0x08001636(Code_Near_Call), 0x080647EE(Code_Near_Call)
  0800151A  10B5              PUSH    {R4,LR}
  0800151C  86B0              SUB     SP, SP, #0x18
  0800151E  02A8              ADD     R0, SP, #0x20+var_18
  08001520  0021              MOVS    R1, #0
  08001522  0022              MOVS    R2, #0
  08001524  0B46              MOV     R3, R1
  08001526  0EC0              STM     R0!, {R1-R3}
  08001528  ADF80010          STRH.W  R1, [SP,#0x20+var_20]
  0800152C  72B6              CPSID   I
  0800152E  4A48              LDR     R0, =SCB_VTOR  ; XREF OUT: 0x08001658:off_8001658, 0xE000ED08:SCB_VTOR
  08001530  4A49              LDR     R1, =Boot_VectorTable  ; XREF OUT: 0x08000000:Boot_VectorTable, 0x0800165C:off_800165C
  08001532  0160              STR     R1, [R0]  ; XREF OUT: 0xE000ED08:SCB_VTOR
  08001534  4A48              LDR     R0, =unk_20000004  ; XREF OUT: 0x08001660:off_8001660, 0x20000004:unk_20000004
  08001536  4B49              LDR     R1, =(unk_20000008 - 0x20000004)  ; XREF OUT: 0x08001664:off_8001664, 0x20000008:unk_20000008
  08001538  0818              ADDS    R0, R1, R0; unk_20000008  ; XREF OUT: 0x20000008:unk_20000008
  0800153A  444C              LDR     R4, =dword_20000000  ; XREF OUT: 0x0800164C:off_800164C, 0x20000000:dword_20000000
  0800153C  2060              STR     R0, [R4]  ; XREF OUT: 0x20000000:dword_20000000
  0800153E  80F8002C          STRB.W  R2, [R0,#(byte_20000C08 - 0x20000008)]  ; XREF OUT: 0x20000C08:byte_20000C08
  08001542  2068              LDR     R0, [R4]  ; XREF OUT: 0x20000000:dword_20000000
  08001544  80F8012C          STRB.W  R2, [R0,#0xC01]
  08001548  2068              LDR     R0, [R4]  ; XREF OUT: 0x20000000:dword_20000000
  0800154A  80F8022C          STRB.W  R2, [R0,#0xC02]
loc_800154E:
  ; XREF IN: 0x0800155C(Code_Near_Jump)
  0800154E  00AA              ADD     R2, SP, #0x20+var_20
  08001550  0DF10101          ADD.W   R1, SP, #0x20+var_20+1
  08001554  02A8              ADD     R0, SP, #0x20+var_18
  08001556  FFF70DFE          BL      sub_8001174  ; XREF OUT: 0x08001174:sub_8001174
  0800155A  0228              CMP     R0, #2
  0800155C  F7D1              BNE     loc_800154E  ; XREF OUT: 0x0800154E:loc_800154E
  0800155E  0020              MOVS    R0, #0
  08001560  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08001564  0198              LDR     R0, [SP,#0x20+var_1C]
  08001566  00F099FA          BL      sub_8001A9C  ; XREF OUT: 0x08001A9C:sub_8001A9C
  0800156A  FFF7EDFE          BL      sub_8001348  ; XREF OUT: 0x08001348:sub_8001348
  0800156E  10B9              CBNZ    R0, loc_8001576  ; XREF OUT: 0x08001576:loc_8001576
  08001570  2068              LDR     R0, [R4]  ; XREF OUT: 0x20000000:dword_20000000
  08001572  0068              LDR     R0, [R0]
  08001574  8047              BLX     R0
loc_8001576:
  ; XREF IN: 0x0800156E(Code_Near_Jump)
  08001576  FFF7ECFD          BL      sub_8001152  ; XREF OUT: 0x08001152:sub_8001152
