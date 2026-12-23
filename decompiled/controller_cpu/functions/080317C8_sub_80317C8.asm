; ============================================================================
; Function: sub_80317C8
; Address:  0x080317C8 - 0x08031886 (size=190 bytes, chunks=1)
; Callers (2):
;   <- 0x080315F4 (sub_80315E4) [Code_Near_Call]
;   <- 0x08065318 (sub_8065312) [Code_Near_Call]
; ============================================================================

sub_80317C8:
  ; XREF IN: 0x080315F4(Code_Near_Call), 0x08065318(Code_Near_Call)
  080317C8  BB49              LDR     R1, =byte_20001E04  ; XREF OUT: 0x08031AB8:off_8031AB8, 0x20001E04:byte_20001E04
  080317CA  0879              LDRB    R0, [R1,#(byte_20001E08 - 0x20001E04)]  ; XREF OUT: 0x20001E08:byte_20001E08
  080317CC  4E28              CMP     R0, #0x4E ; 'N'
  080317CE  28BF              IT CS
  080317D0  0022              MOVCS   R2, #0
  080317D2  09D2              BCS     loc_80317E8  ; XREF OUT: 0x080317E8:loc_80317E8
  080317D4  1F28              CMP     R0, #0x1F
  080317D6  38BF              IT CC
  080317D8  8022              MOVCC   R2, #0x80
  080317DA  05D3              BCC     loc_80317E8  ; XREF OUT: 0x080317E8:loc_80317E8
  080317DC  A0F12702          SUB.W   R2, R0, #0x27 ; '''
  080317E0  272A              CMP     R2, #0x27 ; '''
  080317E2  34BF              ITE CC
  080317E4  4022              MOVCC   R2, #0x40 ; '@'
  080317E6  FF22              MOVCS   R2, #0xFF
loc_80317E8:
  ; XREF IN: 0x080317D2(Code_Near_Jump), 0x080317DA(Code_Near_Jump)
  080317E8  0B7A              LDRB    R3, [R1,#(word_20001E0C - 0x20001E04)]  ; XREF OUT: 0x20001E0C:word_20001E0C
  080317EA  0A72              STRB    R2, [R1,#(word_20001E0C - 0x20001E04)]  ; XREF OUT: 0x20001E0C:word_20001E0C
  080317EC  9A42              CMP     R2, R3
  080317EE  09D1              BNE     loc_8031804  ; XREF OUT: 0x08031804:loc_8031804
  080317F0  FF2A              CMP     R2, #0xFF
  080317F2  07D0              BEQ     loc_8031804  ; XREF OUT: 0x08031804:loc_8031804
  080317F4  A94B              LDR     R3, =byte_20001E24  ; XREF OUT: 0x08031A9C:off_8031A9C, 0x20001E24:byte_20001E24
  080317F6  93F812C0          LDRB.W  R12, [R3,#(byte_20001E36 - 0x20001E24)]  ; XREF OUT: 0x20001E36:byte_20001E36
  080317FA  0CF03F0C          AND.W   R12, R12, #0x3F ; '?'
  080317FE  42EA0C02          ORR.W   R2, R2, R12
  08031802  9A74              STRB    R2, [R3,#(byte_20001E36 - 0x20001E24)]  ; XREF OUT: 0x20001E36:byte_20001E36
loc_8031804:
  ; XREF IN: 0x080317EE(Code_Near_Jump), 0x080317F2(Code_Near_Jump)
  08031804  A0F14F02          SUB.W   R2, R0, #0x4F ; 'O'
  08031808  972A              CMP     R2, #0x97
  0803180A  28BF              IT CS
  0803180C  0022              MOVCS   R2, #0
  0803180E  1FD2              BCS     loc_8031850  ; XREF OUT: 0x08031850:loc_8031850
  08031810  AA4A              LDR     R2, =byte_200017B4  ; XREF OUT: 0x08031ABC:off_8031ABC, 0x200017B4:byte_200017B4
  08031812  02F2AE33          ADDW    R3, R2, #0x3AE
  08031816  92F8AE23          LDRB.W  R2, [R2,#(byte_20001B62 - 0x200017B4)]  ; XREF OUT: 0x20001B62:byte_20001B62
  0803181A  9042              CMP     R0, R2
  0803181C  A2BF              ITTT GE
  0803181E  5A78              LDRBGE  R2, [R3,#(byte_20001B63 - 0x20001B62)]  ; XREF OUT: 0x20001B63:byte_20001B63
  08031820  8242              CMPGE   R2, R0
  08031822  2022              MOVGE   R2, #0x20 ; ' '
  08031824  14DA              BGE     loc_8031850  ; XREF OUT: 0x08031850:loc_8031850
  08031826  9A78              LDRB    R2, [R3,#(byte_20001B64 - 0x20001B62)]  ; XREF OUT: 0x20001B64:byte_20001B64
  08031828  9042              CMP     R0, R2
  0803182A  A2BF              ITTT GE
  0803182C  DA78              LDRBGE  R2, [R3,#(byte_20001B65 - 0x20001B62)]  ; XREF OUT: 0x20001B65:byte_20001B65
  0803182E  8242              CMPGE   R2, R0
  08031830  1022              MOVGE   R2, #0x10
  08031832  0DDA              BGE     loc_8031850  ; XREF OUT: 0x08031850:loc_8031850
  08031834  1A79              LDRB    R2, [R3,#(byte_20001B66 - 0x20001B62)]  ; XREF OUT: 0x20001B66:byte_20001B66
  08031836  9042              CMP     R0, R2
  08031838  A2BF              ITTT GE
  0803183A  5A79              LDRBGE  R2, [R3,#(byte_20001B67 - 0x20001B62)]  ; XREF OUT: 0x20001B67:byte_20001B67
  0803183C  8242              CMPGE   R2, R0
  0803183E  0822              MOVGE   R2, #8
  08031840  06DA              BGE     loc_8031850  ; XREF OUT: 0x08031850:loc_8031850
  08031842  9A79              LDRB    R2, [R3,#(byte_20001B68 - 0x20001B62)]  ; XREF OUT: 0x20001B68:byte_20001B68
  08031844  9042              CMP     R0, R2
  08031846  A3BF              ITTTE GE
  08031848  DA79              LDRBGE  R2, [R3,#(byte_20001B69 - 0x20001B62)]  ; XREF OUT: 0x20001B69:byte_20001B69
  0803184A  8242              CMPGE   R2, R0
  0803184C  0422              MOVGE   R2, #4
  0803184E  FF22              MOVLT   R2, #0xFF
loc_8031850:
  ; XREF IN: 0x0803180E(Code_Near_Jump), 0x08031824(Code_Near_Jump), 0x08031832(Code_Near_Jump), 0x08031840(Code_Near_Jump)
  08031850  4B7A              LDRB    R3, [R1,#(word_20001E0C+1 - 0x20001E04)]  ; XREF OUT: 0x20001E0D
  08031852  4A72              STRB    R2, [R1,#(word_20001E0C+1 - 0x20001E04)]  ; XREF OUT: 0x20001E0D
  08031854  9A42              CMP     R2, R3
  08031856  07D1              BNE     loc_8031868  ; XREF OUT: 0x08031868:loc_8031868
  08031858  FF2A              CMP     R2, #0xFF
  0803185A  05D0              BEQ     loc_8031868  ; XREF OUT: 0x08031868:loc_8031868
  0803185C  8F4B              LDR     R3, =byte_20001E24  ; XREF OUT: 0x08031A9C:off_8031A9C, 0x20001E24:byte_20001E24
  0803185E  997C              LDRB    R1, [R3,#(byte_20001E36 - 0x20001E24)]  ; XREF OUT: 0x20001E36:byte_20001E36
  08031860  01F0C301          AND.W   R1, R1, #0xC3
  08031864  1143              ORRS    R1, R2
  08031866  9974              STRB    R1, [R3,#(byte_20001E36 - 0x20001E24)]  ; XREF OUT: 0x20001E36:byte_20001E36
loc_8031868:
  ; XREF IN: 0x08031856(Code_Near_Jump), 0x0803185A(Code_Near_Jump)
  08031868  8C4B              LDR     R3, =byte_20001E24  ; XREF OUT: 0x08031A9C:off_8031A9C, 0x20001E24:byte_20001E24
  0803186A  D97C              LDRB    R1, [R3,#(byte_20001E37 - 0x20001E24)]  ; XREF OUT: 0x20001E37:byte_20001E37
  0803186C  421A              SUBS    R2, R0, R1
  0803186E  D2B2              UXTB    R2, R2
  08031870  8842              CMP     R0, R1
  08031872  AFBF              ITEEE GE
  08031874  401E              SUBGE   R0, R0, #1
  08031876  5242              NEGLT   R2, R2
  08031878  D2B2              UXTBLT  R2, R2
  0803187A  401C              ADDLT   R0, R0, #1
  0803187C  C0B2              UXTB    R0, R0
  0803187E  022A              CMP     R2, #2
  08031880  28BF              IT CS
  08031882  D874              STRBCS  R0, [R3,#(byte_20001E37 - 0x20001E24)]  ; XREF OUT: 0x20001E37:byte_20001E37
  08031884  7047              BX      LR
