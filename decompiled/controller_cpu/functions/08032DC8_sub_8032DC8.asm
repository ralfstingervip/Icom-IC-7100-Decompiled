; ============================================================================
; Function: sub_8032DC8
; Address:  0x08032DC8 - 0x08032E40 (size=120 bytes, chunks=1)
; Callers (4):
;   <- 0x08030EDC (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030F4E (sub_8030E6A) [Code_Near_Call]
;   <- 0x08066AB2 (sub_8066A9C) [Code_Near_Jump]
;   <- 0x08066C46 (sub_8066C2E) [Code_Near_Call]
; Callees (4):
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x08033266 (sub_8033266) [Code_Near_Call]
;   -> 0x08033282 (sub_8033282) [Code_Near_Call]
;   -> 0x0803340E (sub_803340E) [Code_Near_Call]
; ============================================================================

sub_8032DC8:
  ; XREF IN: 0x08030EDC(Code_Near_Call), 0x08030F4E(Code_Near_Call), 0x08066AB2(Code_Near_Jump), 0x08066C46(Code_Near_Call)
  08032DC8  2DE9F041          PUSH.W  {R4-R8,LR}
  08032DCC  0446              MOV     R4, R0
  08032DCE  0025              MOVS    R5, #0
  08032DD0  1B4E              LDR     R6, =off_8066FA4  ; XREF OUT: 0x08032E40:off_8032E40, 0x08066FA4:off_8066FA4
  08032DD2  B07E              LDRB    R0, [R6,#(byte_8066FBE - 0x8066FA4)]  ; XREF OUT: 0x08066FBE:byte_8066FBE
  08032DD4  A042              CMP     R0, R4
  08032DD6  02DA              BGE     loc_8032DDE  ; XREF OUT: 0x08032DDE:loc_8032DDE
loc_8032DD8:
  ; XREF IN: 0x08032DEC(Code_Near_Jump)
  08032DD8  6FF01000          MOV     R0, #0xFFFFFFEF
  08032DDC  2EE0              B       locret_8032E3C  ; XREF OUT: 0x08032E3C:locret_8032E3C
loc_8032DDE:
  ; XREF IN: 0x08032DD6(Code_Near_Jump)
  08032DDE  194F              LDR     R7, =dword_20013440  ; XREF OUT: 0x08032E44:off_8032E44, 0x20013440:dword_20013440
  08032DE0  7879              LDRB    R0, [R7,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08032DE2  10B9              CBNZ    R0, loc_8032DEA  ; XREF OUT: 0x08032DEA:loc_8032DEA
  08032DE4  F878              LDRB    R0, [R7,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08032DE6  0128              CMP     R0, #1
  08032DE8  01D1              BNE     loc_8032DEE  ; XREF OUT: 0x08032DEE:loc_8032DEE
loc_8032DEA:
  ; XREF IN: 0x08032DE2(Code_Near_Jump)
  08032DEA  002C              CMP     R4, #0
  08032DEC  F4D0              BEQ     loc_8032DD8  ; XREF OUT: 0x08032DD8:loc_8032DD8
loc_8032DEE:
  ; XREF IN: 0x08032DE8(Code_Near_Jump)
  08032DEE  00F0FFFA          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
  08032DF2  24B9              CBNZ    R4, loc_8032DFE  ; XREF OUT: 0x08032DFE:loc_8032DFE
  08032DF4  7889              LDRH    R0, [R7,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08032DF6  7169              LDR     R1, [R6,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08032DF8  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  08032DFC  447A              LDRB    R4, [R0,#9]
loc_8032DFE:
  ; XREF IN: 0x08032DF2(Code_Near_Jump)
  08032DFE  3069              LDR     R0, [R6,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08032E00  10F81480          LDRB.W  R8, [R0,R4,LSL#1]
  08032E04  00EB4400          ADD.W   R0, R0, R4,LSL#1
  08032E08  4078              LDRB    R0, [R0,#1]
  08032E0A  8045              CMP     R8, R0
  08032E0C  13D0              BEQ     loc_8032E36  ; XREF OUT: 0x08032E36:loc_8032E36
  08032E0E  3068              LDR     R0, [R6]; unk_8066F14  ; XREF OUT: 0x08066F14:unk_8066F14, 0x08066FA4:off_8066FA4
  08032E10  18F80000          LDRB.W  R0, [R8,R0]
  08032E14  4007              LSLS    R0, R0, #0x1D
  08032E16  48BF              IT MI
  08032E18  6FF00805          MOVMI   R5, #0xFFFFFFF7
  08032E1C  0BD4              BMI     loc_8032E36  ; XREF OUT: 0x08032E36:loc_8032E36
  08032E1E  4046              MOV     R0, R8
  08032E20  00F021FA          BL      sub_8033266  ; XREF OUT: 0x08033266:sub_8033266
  08032E24  4146              MOV     R1, R8
  08032E26  E0B2              UXTB    R0, R4
  08032E28  00F02BFA          BL      sub_8033282  ; XREF OUT: 0x08033282:sub_8033282
  08032E2C  787A              LDRB    R0, [R7,#(byte_20013449 - 0x20013440)]  ; XREF OUT: 0x20013449:byte_20013449
  08032E2E  A042              CMP     R0, R4
  08032E30  A4BF              ITT GE
  08032E32  0120              MOVGE   R0, #1
  08032E34  F871              STRBGE  R0, [R7,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
loc_8032E36:
  ; XREF IN: 0x08032E0C(Code_Near_Jump), 0x08032E1C(Code_Near_Jump)
  08032E36  2846              MOV     R0, R5
  08032E38  00F0E9FA          BL      sub_803340E  ; XREF OUT: 0x0803340E:sub_803340E
locret_8032E3C:
  ; XREF IN: 0x08032DDC(Code_Near_Jump)
  08032E3C  BDE8F081          POP.W   {R4-R8,PC}
