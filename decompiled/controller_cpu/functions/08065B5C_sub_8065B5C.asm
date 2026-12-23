; ============================================================================
; Function: sub_8065B5C
; Address:  0x08065B5C - 0x08065D9C (size=576 bytes, chunks=1)
; Callers (1):
;   <- 0x080406B6 (sub_804054E) [Code_Near_Call]
; Callees (6):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803ADA8 (sub_803ADA8) [Code_Near_Call]
; ============================================================================

sub_8065B5C:
  ; XREF IN: 0x080406B6(Code_Near_Call), 0x0804096C(Data_Offset)
  08065B5C  70B5              PUSH    {R4-R6,LR}
  08065B5E  8CB0              SUB     SP, SP, #0x30
  08065B60  1C20              MOVS    R0, #0x1C
  08065B62  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065B66  5120              MOVS    R0, #0x51 ; 'Q'
  08065B68  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065B6C  9120              MOVS    R0, #0x91
  08065B6E  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065B72  1D20              MOVS    R0, #0x1D
  08065B74  8DF80300          STRB.W  R0, [SP,#0x40+var_3D]
  08065B78  0122              MOVS    R2, #1
  08065B7A  0221              MOVS    R1, #2
  08065B7C  00A8              ADD     R0, SP, #0x40+var_40
  08065B7E  D5F76DF8          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  08065B82  DFF89844          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0806601C:off_806601C, 0x20001044:unk_20001044
  08065B86  04F27535          ADDW    R5, R4, #0x375
  08065B8A  6879              LDRB    R0, [R5,#(byte_200013BE - 0x200013B9)]  ; XREF OUT: 0x200013BE:byte_200013BE
  08065B8C  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  08065B90  05A8              ADD     R0, SP, #0x40+var_2C
  08065B92  A979              LDRB    R1, [R5,#(byte_200013BF - 0x200013B9)]  ; XREF OUT: 0x200013BF:byte_200013BF
  08065B94  4170              STRB    R1, [R0,#1]
  08065B96  E979              LDRB    R1, [R5,#(byte_200013C0 - 0x200013B9)]  ; XREF OUT: 0x200013C0:byte_200013C0
  08065B98  8170              STRB    R1, [R0,#2]
  08065B9A  287A              LDRB    R0, [R5,#(byte_200013C1 - 0x200013B9)]  ; XREF OUT: 0x200013C1:byte_200013C1
  08065B9C  8DF80400          STRB.W  R0, [SP,#0x40+var_3C]
  08065BA0  DFF87C64          LDR.W   R6, =0x802EE8C  ; XREF OUT: 0x08066020:dword_8066020
  08065BA4  0023              MOVS    R3, #0
  08065BA6  3246              MOV     R2, R6
  08065BA8  5521              MOVS    R1, #0x55 ; 'U'
  08065BAA  2020              MOVS    R0, #0x20 ; ' '
  08065BAC  D6F764FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08065BB0  3D20              MOVS    R0, #0x3D ; '='
  08065BB2  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065BB6  5520              MOVS    R0, #0x55 ; 'U'
  08065BB8  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065BBC  1220              MOVS    R0, #0x12
  08065BBE  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065BC2  0220              MOVS    R0, #2
  08065BC4  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  08065BC8  0320              MOVS    R0, #3
  08065BCA  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08065BCE  05A8              ADD     R0, SP, #0x40+var_2C
  08065BD0  0390              STR     R0, [SP,#0x40+var_34]
  08065BD2  0321              MOVS    R1, #3
  08065BD4  CAF737FA          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08065BD8  0220              MOVS    R0, #2
  08065BDA  8DF81100          STRB.W  R0, [SP,#0x40+var_2F]
  08065BDE  0020              MOVS    R0, #0
  08065BE0  8DF81200          STRB.W  R0, [SP,#0x40+var_2E]
  08065BE4  0022              MOVS    R2, #0
  08065BE6  02A9              ADD     R1, SP, #0x40+var_38
  08065BE8  00A8              ADD     R0, SP, #0x40+var_40
  08065BEA  D4F7F3FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065BEE  4F20              MOVS    R0, #0x4F ; 'O'
  08065BF0  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065BF4  5520              MOVS    R0, #0x55 ; 'U'
  08065BF6  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065BFA  0520              MOVS    R0, #5
  08065BFC  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065C00  0220              MOVS    R0, #2
  08065C02  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  08065C06  0120              MOVS    R0, #1
  08065C08  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08065C0C  01A8              ADD     R0, SP, #0x40+var_3C
  08065C0E  0390              STR     R0, [SP,#0x40+var_34]
  08065C10  0121              MOVS    R1, #1
  08065C12  CAF718FA          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08065C16  0020              MOVS    R0, #0
  08065C18  8DF81100          STRB.W  R0, [SP,#0x40+var_2F]
  08065C1C  8DF81200          STRB.W  R0, [SP,#0x40+var_2E]
  08065C20  0246              MOV     R2, R0
  08065C22  02A9              ADD     R1, SP, #0x40+var_38
  08065C24  00A8              ADD     R0, SP, #0x40+var_40
  08065C26  D4F7D5FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065C2A  687A              LDRB    R0, [R5,#(byte_200013C2 - 0x200013B9)]  ; XREF OUT: 0x200013C2:byte_200013C2
  08065C2C  8DF80600          STRB.W  R0, [SP,#0x40+var_3A]
  08065C30  A87A              LDRB    R0, [R5,#(byte_200013C3 - 0x200013B9)]  ; XREF OUT: 0x200013C3:byte_200013C3
  08065C32  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08065C36  06A8              ADD     R0, SP, #0x40+var_28
  08065C38  E97A              LDRB    R1, [R5,#(byte_200013C4 - 0x200013B9)]  ; XREF OUT: 0x200013C4:byte_200013C4
  08065C3A  4170              STRB    R1, [R0,#1]
  08065C3C  297B              LDRB    R1, [R5,#(byte_200013C5 - 0x200013B9)]  ; XREF OUT: 0x200013C5:byte_200013C5
  08065C3E  8170              STRB    R1, [R0,#2]
  08065C40  687B              LDRB    R0, [R5,#(byte_200013C6 - 0x200013B9)]  ; XREF OUT: 0x200013C6:byte_200013C6
  08065C42  8DF80500          STRB.W  R0, [SP,#0x40+var_3B]
  08065C46  0023              MOVS    R3, #0
  08065C48  06F10802          ADD.W   R2, R6, #8
  08065C4C  6021              MOVS    R1, #0x60 ; '`'
  08065C4E  2020              MOVS    R0, #0x20 ; ' '
  08065C50  D6F712FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08065C54  3720              MOVS    R0, #0x37 ; '7'
  08065C56  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065C5A  6020              MOVS    R0, #0x60 ; '`'
  08065C5C  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065C60  0620              MOVS    R0, #6
  08065C62  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065C66  0220              MOVS    R0, #2
  08065C68  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  08065C6C  0120              MOVS    R0, #1
  08065C6E  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08065C72  0DF10600          ADD.W   R0, SP, #0x40+var_3A
  08065C76  0390              STR     R0, [SP,#0x40+var_34]
  08065C78  0121              MOVS    R1, #1
  08065C7A  CAF7E4F9          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08065C7E  0020              MOVS    R0, #0
  08065C80  8DF81100          STRB.W  R0, [SP,#0x40+var_2F]
  08065C84  8DF81200          STRB.W  R0, [SP,#0x40+var_2E]
  08065C88  0246              MOV     R2, R0
  08065C8A  02A9              ADD     R1, SP, #0x40+var_38
  08065C8C  00A8              ADD     R0, SP, #0x40+var_40
  08065C8E  D4F7A1FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065C92  3D20              MOVS    R0, #0x3D ; '='
  08065C94  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065C98  6020              MOVS    R0, #0x60 ; '`'
  08065C9A  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065C9E  1220              MOVS    R0, #0x12
  08065CA0  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065CA4  0220              MOVS    R0, #2
  08065CA6  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  08065CAA  0320              MOVS    R0, #3
  08065CAC  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08065CB0  06A8              ADD     R0, SP, #0x40+var_28
  08065CB2  0390              STR     R0, [SP,#0x40+var_34]
  08065CB4  0321              MOVS    R1, #3
  08065CB6  CAF7C6F9          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08065CBA  0220              MOVS    R0, #2
  08065CBC  8DF81100          STRB.W  R0, [SP,#0x40+var_2F]
  08065CC0  0020              MOVS    R0, #0
  08065CC2  8DF81200          STRB.W  R0, [SP,#0x40+var_2E]
  08065CC6  0246              MOV     R2, R0
  08065CC8  02A9              ADD     R1, SP, #0x40+var_38
  08065CCA  00A8              ADD     R0, SP, #0x40+var_40
  08065CCC  D4F782FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065CD0  4F20              MOVS    R0, #0x4F ; 'O'
  08065CD2  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065CD6  6020              MOVS    R0, #0x60 ; '`'
  08065CD8  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065CDC  0520              MOVS    R0, #5
  08065CDE  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065CE2  0220              MOVS    R0, #2
  08065CE4  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  08065CE8  0120              MOVS    R0, #1
  08065CEA  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08065CEE  0DF10500          ADD.W   R0, SP, #0x40+var_3B
  08065CF2  0390              STR     R0, [SP,#0x40+var_34]
  08065CF4  0121              MOVS    R1, #1
  08065CF6  CAF7A6F9          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08065CFA  0020              MOVS    R0, #0
  08065CFC  8DF81100          STRB.W  R0, [SP,#0x40+var_2F]
  08065D00  8DF81200          STRB.W  R0, [SP,#0x40+var_2E]
  08065D04  0246              MOV     R2, R0
  08065D06  02A9              ADD     R1, SP, #0x40+var_38
  08065D08  00A8              ADD     R0, SP, #0x40+var_40
  08065D0A  D4F763FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065D0E  94F87503          LDRB.W  R0, [R4,#(byte_200013B9 - 0x20001044)]  ; XREF OUT: 0x200013B9:byte_200013B9
  08065D12  C009              LSRS    R0, R0, #7
  08065D14  9DF81C10          LDRB.W  R1, [SP,#0x40+var_24]
  08065D18  60F3C711          BFI.W   R1, R0, #7, #1
  08065D1C  8DF81C10          STRB.W  R1, [SP,#0x40+var_24]
  08065D20  94F87503          LDRB.W  R0, [R4,#(byte_200013B9 - 0x20001044)]  ; XREF OUT: 0x200013B9:byte_200013B9
  08065D24  8009              LSRS    R0, R0, #6
  08065D26  60F38611          BFI.W   R1, R0, #6, #1
  08065D2A  8DF81C10          STRB.W  R1, [SP,#0x40+var_24]
  08065D2E  94F87503          LDRB.W  R0, [R4,#(byte_200013B9 - 0x20001044)]  ; XREF OUT: 0x200013B9:byte_200013B9
  08065D32  4009              LSRS    R0, R0, #5
  08065D34  60F34511          BFI.W   R1, R0, #5, #1
  08065D38  8DF81C10          STRB.W  R1, [SP,#0x40+var_24]
  08065D3C  94F87503          LDRB.W  R0, [R4,#(byte_200013B9 - 0x20001044)]  ; XREF OUT: 0x200013B9:byte_200013B9
  08065D40  0009              LSRS    R0, R0, #4
  08065D42  60F30411          BFI.W   R1, R0, #4, #1
  08065D46  8DF81C10          STRB.W  R1, [SP,#0x40+var_24]
  08065D4A  6878              LDRB    R0, [R5,#(byte_200013BA - 0x200013B9)]  ; XREF OUT: 0x200013BA:byte_200013BA
  08065D4C  8DF81D00          STRB.W  R0, [SP,#0x40+var_23]
  08065D50  A878              LDRB    R0, [R5,#(byte_200013BB - 0x200013B9)]  ; XREF OUT: 0x200013BB:byte_200013BB
  08065D52  8DF81E00          STRB.W  R0, [SP,#0x40+var_22]
  08065D56  E878              LDRB    R0, [R5,#(byte_200013BC - 0x200013B9)]  ; XREF OUT: 0x200013BC:byte_200013BC
  08065D58  8DF81F00          STRB.W  R0, [SP,#0x40+var_21]
  08065D5C  2879              LDRB    R0, [R5,#(byte_200013BD - 0x200013B9)]  ; XREF OUT: 0x200013BD:byte_200013BD
  08065D5E  8DF82000          STRB.W  R0, [SP,#0x40+var_20]
  08065D62  0422              MOVS    R2, #4
  08065D64  04F27A31          ADDW    R1, R4, #0x37A
  08065D68  0DF12100          ADD.W   R0, SP, #0x40+var_1F
  08065D6C  CAF78CFC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08065D70  0522              MOVS    R2, #5
  08065D72  04F27E31          ADDW    R1, R4, #0x37E
  08065D76  0DF12500          ADD.W   R0, SP, #0x40+var_1B
  08065D7A  CAF785FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08065D7E  7B20              MOVS    R0, #0x7B ; '{'
  08065D80  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08065D84  6820              MOVS    R0, #0x68 ; 'h'
  08065D86  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08065D8A  4920              MOVS    R0, #0x49 ; 'I'
  08065D8C  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08065D90  07A9              ADD     R1, SP, #0x40+var_24
  08065D92  00A8              ADD     R0, SP, #0x40+var_40
  08065D94  D5F708F8          BL      sub_803ADA8  ; XREF OUT: 0x0803ADA8:sub_803ADA8
  08065D98  0CB0              ADD     SP, SP, #0x30 ; '0'
  08065D9A  70BD              POP     {R4-R6,PC}
