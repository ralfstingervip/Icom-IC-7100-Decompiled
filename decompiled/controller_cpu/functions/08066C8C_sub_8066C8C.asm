; ============================================================================
; Function: sub_8066C8C
; Address:  0x08066C8C - 0x08066D36 (size=170 bytes, chunks=1)
; Callers (1):
;   <- 0x08066C0E (sub_8066B96) [Code_Near_Call]
; Callees (4):
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x08033266 (sub_8033266) [Code_Near_Call]
;   -> 0x08033490 (sub_8033490) [Code_Near_Call]
;   -> 0x0803340E (sub_803340E) [Code_Near_Call]
; ============================================================================

sub_8066C8C:
  ; XREF IN: 0x08066A7A(Data_Offset)
  08066C8C  5B00              LSLS    R3, R3, #1
  08066C8E  CB01              LSLS    R3, R1, #7
  08066C90  3C00              MOVS    R4, R7
  08066C92  9800              LSLS    R0, R3, #2
loc_8066C94:
  ; XREF IN: 0x08066C0E(Code_Near_Call)
  08066C94  2DE9F041          PUSH.W  {R4-R8,LR}
  08066C98  0446              MOV     R4, R0
  08066C9A  0025              MOVS    R5, #0
  08066C9C  6FF01808          MOV     R8, #0xFFFFFFE7
  08066CA0  254F              LDR     R7, =dword_20013440  ; XREF OUT: 0x08066D38:off_8066D38, 0x20013440:dword_20013440
  08066CA2  F878              LDRB    R0, [R7,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08066CA4  0128              CMP     R0, #1
  08066CA6  43D0              BEQ     loc_8066D30  ; XREF OUT: 0x08066D30:loc_8066D30
  08066CA8  7879              LDRB    R0, [R7,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08066CAA  0028              CMP     R0, #0
  08066CAC  40D1              BNE     loc_8066D30  ; XREF OUT: 0x08066D30:loc_8066D30
  08066CAE  7889              LDRH    R0, [R7,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08066CB0  2249              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08066D3C:off_8066D3C, 0x08066FA4:off_8066FA4
  08066CB2  0A68              LDR     R2, [R1]; unk_8066F14  ; XREF OUT: 0x08066F14:unk_8066F14, 0x08066FA4:off_8066FA4
  08066CB4  825C              LDRB    R2, [R0,R2]
  08066CB6  5207              LSLS    R2, R2, #0x1D
  08066CB8  48BF              IT MI
  08066CBA  6FF00808          MOVMI   R8, #0xFFFFFFF7
  08066CBE  37D4              BMI     loc_8066D30  ; XREF OUT: 0x08066D30:loc_8066D30
  08066CC0  14F1010F          CMN.W   R4, #1
  08066CC4  04D0              BEQ     loc_8066CD0  ; XREF OUT: 0x08066CD0:loc_8066CD0
  08066CC6  002C              CMP     R4, #0
  08066CC8  48BF              IT MI
  08066CCA  6FF01008          MOVMI   R8, #0xFFFFFFEF
  08066CCE  2FD4              BMI     loc_8066D30  ; XREF OUT: 0x08066D30:loc_8066D30
loc_8066CD0:
  ; XREF IN: 0x08066CC4(Code_Near_Jump)
  08066CD0  4969              LDR     R1, [R1,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08066CD2  51F82060          LDR.W   R6, [R1,R0,LSL#2]
  08066CD6  CCF78BFB          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
  08066CDA  B07A              LDRB    R0, [R6,#0xA]
  08066CDC  10BB              CBNZ    R0, loc_8066D24  ; XREF OUT: 0x08066D24:loc_8066D24
  08066CDE  14B9              CBNZ    R4, loc_8066CE6  ; XREF OUT: 0x08066CE6:loc_8066CE6
  08066CE0  6FF03105          MOV     R5, #0xFFFFFFCE
  08066CE4  20E0              B       loc_8066D28  ; XREF OUT: 0x08066D28:loc_8066D28
loc_8066CE6:
  ; XREF IN: 0x08066CDE(Code_Near_Jump)
  08066CE6  3868              LDR     R0, [R7]  ; XREF OUT: 0x20013440:dword_20013440
  08066CE8  D0B9              CBNZ    R0, loc_8066D20  ; XREF OUT: 0x08066D20:loc_8066D20
  08066CEA  B888              LDRH    R0, [R7,#(word_20013444 - 0x20013440)]  ; XREF OUT: 0x20013444:word_20013444
  08066CEC  C0B9              CBNZ    R0, loc_8066D20  ; XREF OUT: 0x08066D20:loc_8066D20
  08066CEE  7889              LDRH    R0, [R7,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08066CF0  C0B2              UXTB    R0, R0
  08066CF2  CCF7B8FA          BL      sub_8033266  ; XREF OUT: 0x08033266:sub_8033266
  08066CF6  4420              MOVS    R0, #0x44 ; 'D'
  08066CF8  B071              STRB    R0, [R6,#6]
  08066CFA  3572              STRB    R5, [R6,#8]
  08066CFC  14F1010F          CMN.W   R4, #1
  08066D00  0BD0              BEQ     loc_8066D1A  ; XREF OUT: 0x08066D1A:loc_8066D1A
  08066D02  2346              MOV     R3, R4
  08066D04  07F10C02          ADD.W   R2, R7, #0xC
  08066D08  3146              MOV     R1, R6
  08066D0A  7889              LDRH    R0, [R7,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08066D0C  C0B2              UXTB    R0, R0
  08066D0E  CCF7BFFB          BL      sub_8033490  ; XREF OUT: 0x08033490:sub_8033490
  08066D12  B079              LDRB    R0, [R6,#6]
  08066D14  40F08000          ORR.W   R0, R0, #0x80
  08066D18  B071              STRB    R0, [R6,#6]
loc_8066D1A:
  ; XREF IN: 0x08066D00(Code_Near_Jump)
  08066D1A  0120              MOVS    R0, #1
  08066D1C  F871              STRB    R0, [R7,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
  08066D1E  03E0              B       loc_8066D28  ; XREF OUT: 0x08066D28:loc_8066D28
loc_8066D20:
  ; XREF IN: 0x08066CE8(Code_Near_Jump), 0x08066CEC(Code_Near_Jump)
  08066D20  4546              MOV     R5, R8
  08066D22  01E0              B       loc_8066D28  ; XREF OUT: 0x08066D28:loc_8066D28
loc_8066D24:
  ; XREF IN: 0x08066CDC(Code_Near_Jump)
  08066D24  401E              SUBS    R0, R0, #1
  08066D26  B072              STRB    R0, [R6,#0xA]
loc_8066D28:
  ; XREF IN: 0x08066CE4(Code_Near_Jump), 0x08066D1E(Code_Near_Jump), 0x08066D22(Code_Near_Jump)
  08066D28  2846              MOV     R0, R5
  08066D2A  CCF770FB          BL      sub_803340E  ; XREF OUT: 0x0803340E:sub_803340E
  08066D2E  8046              MOV     R8, R0
loc_8066D30:
  ; XREF IN: 0x08066CA6(Code_Near_Jump), 0x08066CAC(Code_Near_Jump), 0x08066CBE(Code_Near_Jump), 0x08066CCE(Code_Near_Jump)
  08066D30  4046              MOV     R0, R8
  08066D32  BDE8F081          POP.W   {R4-R8,PC}
