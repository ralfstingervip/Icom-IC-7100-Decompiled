; ============================================================================
; Function: sub_802F0FA
; Address:  0x0802F0FA - 0x0802F170 (size=118 bytes, chunks=1)
; Callers (82):
;   <- 0x0802F03C (sub_802F002) [Code_Near_Call]
;   <- 0x0802F04C (sub_802F002) [Code_Near_Call]
;   <- 0x0802F07E (sub_802F002) [Code_Near_Call]
;   <- 0x0802F08C (sub_802F002) [Code_Near_Call]
;   <- 0x08031D1C (sub_8031CEE) [Code_Near_Call]
;   <- 0x080343F6 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034400 (sub_80343B4) [Code_Near_Call]
;   <- 0x0803440A (sub_80343B4) [Code_Near_Call]
;   <- 0x08034414 (sub_80343B4) [Code_Near_Call]
;   <- 0x0803441E (sub_80343B4) [Code_Near_Call]
;   <- 0x08034936 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034940 (sub_80348F4) [Code_Near_Call]
;   <- 0x0803494A (sub_80348F4) [Code_Near_Call]
;   <- 0x08034954 (sub_80348F4) [Code_Near_Call]
;   <- 0x0803495E (sub_80348F4) [Code_Near_Call]
;   <- 0x08035288 (sub_803520E) [Code_Near_Call]
;   <- 0x0803529C (sub_803520E) [Code_Near_Call]
;   <- 0x080353E4 (sub_803520E) [Code_Near_Call]
;   <- 0x080353F8 (sub_803520E) [Code_Near_Call]
;   <- 0x08035754 (sub_803520E) [Code_Near_Call]
;   <- 0x08035768 (sub_803520E) [Code_Near_Call]
;   <- 0x080361CE (sub_8036142) [Code_Near_Call]
;   <- 0x080361D8 (sub_8036142) [Code_Near_Call]
;   <- 0x080361E2 (sub_8036142) [Code_Near_Call]
;   <- 0x080365C8 (sub_8036142) [Code_Near_Call]
;   <- 0x080365DC (sub_8036142) [Code_Near_Call]
;   <- 0x08036A70 (sub_8036142) [Code_Near_Call]
;   <- 0x08036A7C (sub_8036142) [Code_Near_Call]
;   <- 0x08037D30 (sub_8036142) [Code_Near_Call]
;   <- 0x08037D44 (sub_8036142) [Code_Near_Call]
;   <- 0x08037FBA (sub_8036142) [Code_Near_Call]
;   <- 0x08037FCE (sub_8036142) [Code_Near_Call]
;   <- 0x080383F8 (sub_8036142) [Code_Near_Call]
;   <- 0x0803840C (sub_8036142) [Code_Near_Call]
;   <- 0x08038B9A (sub_8036142) [Code_Near_Call]
;   <- 0x08038BAE (sub_8036142) [Code_Near_Call]
;   <- 0x0803915A (sub_8036142) [Code_Near_Call]
;   <- 0x0803916E (sub_8036142) [Code_Near_Call]
;   <- 0x0803921E (sub_8036142) [Code_Near_Call]
;   <- 0x08039232 (sub_8036142) [Code_Near_Call]
;   <- 0x08039574 (sub_8036142) [Code_Near_Call]
;   <- 0x08039588 (sub_8036142) [Code_Near_Call]
;   <- 0x08039612 (sub_8036142) [Code_Near_Call]
;   <- 0x08039626 (sub_8036142) [Code_Near_Call]
;   <- 0x08039AB4 (sub_8036142) [Code_Near_Call]
;   <- 0x08039ABE (sub_8036142) [Code_Near_Call]
;   <- 0x08039AC8 (sub_8036142) [Code_Near_Call]
;   <- 0x08039F34 (sub_8039EB0) [Code_Near_Call]
;   <- 0x08039F48 (sub_8039EB0) [Code_Near_Call]
;   <- 0x0803A53C (sub_803A48C) [Code_Near_Call]
;   ... (32 more callers)
; ============================================================================

sub_802F0FA:
  ; XREF IN: 0x0802F03C(Code_Near_Call), 0x0802F04C(Code_Near_Call), 0x0802F07E(Code_Near_Call), 0x0802F08C(Code_Near_Call), 0x08031D1C(Code_Near_Call), 0x080343F6(Code_Near_Call), 0x08034400(Code_Near_Call), 0x0803440A(Code_Near_Call), ... (+74)
  0802F0FA  C828              CMP     R0, #0xC8
  0802F0FC  00D3              BCC     loc_802F100  ; XREF OUT: 0x0802F100:loc_802F100
  0802F0FE  7047              BX      LR
loc_802F100:
  ; XREF IN: 0x0802F0FC(Code_Near_Jump)
  0802F100  F0B4              PUSH    {R4-R7}
  0802F102  8029              CMP     R1, #0x80
  0802F104  32D2              BCS     loc_802F16C  ; XREF OUT: 0x0802F16C:loc_802F16C
  0802F106  1300              MOVS    R3, R2
  0802F108  30D0              BEQ     loc_802F16C  ; XREF OUT: 0x0802F16C:loc_802F16C
  0802F10A  8B18              ADDS    R3, R1, R2
  0802F10C  9BB2              UXTH    R3, R3
  0802F10E  802B              CMP     R3, #0x80
  0802F110  24BF              ITT CS
  0802F112  C1F18002          RSBCS.W R2, R1, #0x80
  0802F116  D2B2              UXTBCS  R2, R2
  0802F118  CB08              LSRS    R3, R1, #3
  0802F11A  102B              CMP     R3, #0x10
  0802F11C  26D2              BCS     loc_802F16C  ; XREF OUT: 0x0802F16C:loc_802F16C
  0802F11E  C824              MOVS    R4, #0xC8
  0802F120  DFF8745B          LDR.W   R5, =unk_20000008  ; XREF OUT: 0x0802FC98:off_802FC98, 0x20000008:unk_20000008
  0802F124  4019              ADDS    R0, R0, R5
  0802F126  04FB0300          MLA.W   R0, R4, R3, R0
  0802F12A  C3F11003          RSB.W   R3, R3, #0x10
  0802F12E  0FF24404          ADR.W   R4, unk_802F174  ; XREF OUT: 0x0802F174:unk_802F174
loc_802F132:
  ; XREF IN: 0x0802F16A(Code_Near_Jump)
  0802F132  082A              CMP     R2, #8
  0802F134  ACBF              ITE GE
  0802F136  0825              MOVGE   R5, #8
  0802F138  D5B2              UXTBLT  R5, R2
  0802F13A  01F00706          AND.W   R6, R1, #7
  0802F13E  0021              MOVS    R1, #0
  0802F140  0778              LDRB    R7, [R0]
  0802F142  15F804C0          LDRB.W  R12, [R5,R4]
  0802F146  0CFA06FC          LSL.W   R12, R12, R6
  0802F14A  4CEA0707          ORR.W   R7, R12, R7
  0802F14E  0770              STRB    R7, [R0]
  0802F150  C6F10807          RSB.W   R7, R6, #8
  0802F154  AF42              CMP     R7, R5
  0802F156  BABF              ITTE LT
  0802F158  9219              ADDLT   R2, R2, R6
  0802F15A  083A              SUBLT   R2, #8
  0802F15C  521B              SUBGE   R2, R2, R5
  0802F15E  12B2              SXTH    R2, R2
  0802F160  012A              CMP     R2, #1
  0802F162  03DB              BLT     loc_802F16C  ; XREF OUT: 0x0802F16C:loc_802F16C
  0802F164  00F2C800          ADDW    R0, R0, #0xC8
  0802F168  5B1E              SUBS    R3, R3, #1
  0802F16A  E2D1              BNE     loc_802F132  ; XREF OUT: 0x0802F132:loc_802F132
loc_802F16C:
  ; XREF IN: 0x0802F104(Code_Near_Jump), 0x0802F108(Code_Near_Jump), 0x0802F11C(Code_Near_Jump), 0x0802F162(Code_Near_Jump)
  0802F16C  F0BC              POP     {R4-R7}
  0802F16E  7047              BX      LR
