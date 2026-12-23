; ============================================================================
; Function: sub_803173C
; Address:  0x0803173C - 0x080317C0 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x08031606 (sub_80315E4) [Code_Near_Call]
; ============================================================================

sub_803173C:
  ; XREF IN: 0x08031606(Code_Near_Call)
  0803173C  F0B4              PUSH    {R4-R7}
  0803173E  DE4B              LDR     R3, =byte_20001E04  ; XREF OUT: 0x08031AB8:off_8031AB8, 0x20001E04:byte_20001E04
  08031740  C218              ADDS    R2, R0, R3
  08031742  C318              ADDS    R3, R0, R3
  08031744  03F20C03          ADDW    R3, R3, #0xC
  08031748  00EB4004          ADD.W   R4, R0, R0,LSL#1
  0803174C  0FF28035          ADR.W   R5, unk_8031AD0  ; XREF OUT: 0x08031AD0:unk_8031AD0
  08031750  05EB8404          ADD.W   R4, R5, R4,LSL#2
loc_8031754:
  ; XREF IN: 0x080317BA(Code_Near_Jump)
  08031754  1678              LDRB    R6, [R2]
  08031756  0027              MOVS    R7, #0
  08031758  E62E              CMP     R6, #0xE6
  0803175A  16D2              BCS     loc_803178A  ; XREF OUT: 0x0803178A:loc_803178A
  0803175C  B92E              CMP     R6, #0xB9
  0803175E  24BF              ITT CS
  08031760  0127              MOVCS   R7, #1
  08031762  4FF0CC0C          MOVCS.W R12, #0xCC
  08031766  0DD2              BCS     loc_8031784  ; XREF OUT: 0x08031784:loc_8031784
  08031768  742E              CMP     R6, #0x74 ; 't'
  0803176A  24BF              ITT CS
  0803176C  0227              MOVCS   R7, #2
  0803176E  4FF08D0C          MOVCS.W R12, #0x8D
  08031772  07D2              BCS     loc_8031784  ; XREF OUT: 0x08031784:loc_8031784
  08031774  352E              CMP     R6, #0x35 ; '5'
  08031776  27BF              ITTEE CS
  08031778  0327              MOVCS   R7, #3
  0803177A  4FF0480C          MOVCS.W R12, #0x48 ; 'H'
  0803177E  0427              MOVCC   R7, #4
  08031780  4FF0190C          MOVCC.W R12, #0x19
loc_8031784:
  ; XREF IN: 0x08031766(Code_Near_Jump), 0x08031772(Code_Near_Jump)
  08031784  B445              CMP     R12, R6
  08031786  B8BF              IT LT
  08031788  FF27              MOVLT   R7, #0xFF
loc_803178A:
  ; XREF IN: 0x0803175A(Code_Near_Jump)
  0803178A  1E78              LDRB    R6, [R3]
  0803178C  1F70              STRB    R7, [R3]
  0803178E  B742              CMP     R7, R6
  08031790  0CD1              BNE     loc_80317AC  ; XREF OUT: 0x080317AC:loc_80317AC
  08031792  FF2F              CMP     R7, #0xFF
  08031794  1CBF              ITT NE
  08031796  2668              LDRNE   R6, [R4]
  08031798  002E              CMPNE   R6, #0
  0803179A  07D0              BEQ     loc_80317AC  ; XREF OUT: 0x080317AC:loc_80317AC
  0803179C  3678              LDRB    R6, [R6]
  0803179E  2579              LDRB    R5, [R4,#4]
  080317A0  2E40              ANDS    R6, R5
  080317A2  3F19              ADDS    R7, R7, R4
  080317A4  7F79              LDRB    R7, [R7,#5]
  080317A6  3E43              ORRS    R6, R7
  080317A8  2768              LDR     R7, [R4]
  080317AA  3E70              STRB    R6, [R7]
loc_80317AC:
  ; XREF IN: 0x08031790(Code_Near_Jump), 0x0803179A(Code_Near_Jump)
  080317AC  401C              ADDS    R0, R0, #1
  080317AE  C0B2              UXTB    R0, R0
  080317B0  04F20C04          ADDW    R4, R4, #0xC
  080317B4  5B1C              ADDS    R3, R3, #1
  080317B6  521C              ADDS    R2, R2, #1
  080317B8  8142              CMP     R1, R0
  080317BA  CBDA              BGE     loc_8031754  ; XREF OUT: 0x08031754:loc_8031754
  080317BC  F0BC              POP     {R4-R7}
  080317BE  7047              BX      LR
