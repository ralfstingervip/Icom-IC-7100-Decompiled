; ============================================================================
; Function: sub_802FBE8
; Address:  0x0802FBE8 - 0x0802FC98 (size=176 bytes, chunks=1)
; Callers (233):
;   <- 0x0802F3F8 (sub_802F358) [Code_Near_Call]
;   <- 0x0803020E (sub_8030124) [Code_Near_Call]
;   <- 0x08031BF6 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031C08 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031C1A (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031C2C (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031D52 (sub_8031CEE) [Code_Near_Call]
;   <- 0x08033F74 (sub_8033990) [Code_Near_Call]
;   <- 0x08033F92 (sub_8033990) [Code_Near_Call]
;   <- 0x0803402A (sub_8033990) [Code_Near_Call]
;   <- 0x08034048 (sub_8033990) [Code_Near_Call]
;   <- 0x080346FC (sub_80343B4) [Code_Near_Call]
;   <- 0x08034712 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034736 (sub_80343B4) [Code_Near_Call]
;   <- 0x0803474C (sub_80343B4) [Code_Near_Call]
;   <- 0x08034770 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034786 (sub_80343B4) [Code_Near_Call]
;   <- 0x080347AA (sub_80343B4) [Code_Near_Call]
;   <- 0x080347C0 (sub_80343B4) [Code_Near_Call]
;   <- 0x080347D6 (sub_80343B4) [Code_Near_Call]
;   <- 0x080347EC (sub_80343B4) [Code_Near_Call]
;   <- 0x08034808 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034824 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034840 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034D3E (sub_80348F4) [Code_Near_Call]
;   <- 0x08034D54 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034D6A (sub_80348F4) [Code_Near_Call]
;   <- 0x08034D7E (sub_80348F4) [Code_Near_Call]
;   <- 0x08034D94 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034DAA (sub_80348F4) [Code_Near_Call]
;   <- 0x08034DBE (sub_80348F4) [Code_Near_Call]
;   <- 0x08034DD4 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034DEA (sub_80348F4) [Code_Near_Call]
;   <- 0x08034DFE (sub_80348F4) [Code_Near_Call]
;   <- 0x08034E14 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034E2A (sub_80348F4) [Code_Near_Call]
;   <- 0x08034E40 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034E56 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034E72 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034FBE (sub_8034ED4) [Code_Near_Call]
;   <- 0x08034FDA (sub_8034ED4) [Code_Near_Call]
;   <- 0x08034FF6 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035012 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035028 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035044 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035060 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035158 (sub_8035074) [Code_Near_Call]
;   <- 0x08035174 (sub_8035074) [Code_Near_Call]
;   <- 0x08035190 (sub_8035074) [Code_Near_Call]
;   <- 0x080351AC (sub_8035074) [Code_Near_Call]
;   ... (183 more callers)
; ============================================================================

sub_802FBE8:
  ; XREF IN: 0x0802F3F8(Code_Near_Call), 0x0803020E(Code_Near_Call), 0x08031BF6(Code_Near_Call), 0x08031C08(Code_Near_Call), 0x08031C1A(Code_Near_Call), 0x08031C2C(Code_Near_Call), 0x08031D52(Code_Near_Call), 0x08033F74(Code_Near_Call), ... (+225)
  0802FBE8  F0B5              PUSH    {R4-R7,LR}
  0802FBEA  059C              LDR     R4, [SP,#0x14+arg_0]
  0802FBEC  CD08              LSRS    R5, R1, #3
  0802FBEE  01F00706          AND.W   R6, R1, #7
  0802FBF2  5F18              ADDS    R7, R3, R1
  0802FBF4  BFB2              UXTH    R7, R7
  0802FBF6  812F              CMP     R7, #0x81
  0802FBF8  28BF              IT CS
  0802FBFA  C1F18003          RSBCS.W R3, R1, #0x80
  0802FBFE  DBB2              UXTB    R3, R3
  0802FC00  9919              ADDS    R1, R3, R6
  0802FC02  89B2              UXTH    R1, R1
  0802FC04  0929              CMP     R1, #9
  0802FC06  26BF              ITTE CS
  0802FC08  C6F10807          RSBCS.W R7, R6, #8
  0802FC0C  FFB2              UXTBCS  R7, R7
  0802FC0E  1F46              MOVCC   R7, R3
  0802FC10  D91B              SUBS    R1, R3, R7
  0802FC12  C828              CMP     R0, #0xC8
  0802FC14  3FD2              BCS     locret_802FC96  ; XREF OUT: 0x0802FC96:locret_802FC96
  0802FC16  8318              ADDS    R3, R0, R2
  0802FC18  9BB2              UXTH    R3, R3
  0802FC1A  C82B              CMP     R3, #0xC8
  0802FC1C  06D3              BCC     loc_802FC2C  ; XREF OUT: 0x0802FC2C:loc_802FC2C
  0802FC1E  C0F1C802          RSB.W   R2, R0, #0xC8
  0802FC22  03E0              B       loc_802FC2C  ; XREF OUT: 0x0802FC2C:loc_802FC2C
loc_802FC24:
  ; XREF IN: 0x0802FC94(Code_Near_Jump)
  0802FC24  C91B              SUBS    R1, R1, R7
  0802FC26  6D1C              ADDS    R5, R5, #1
  0802FC28  EDB2              UXTB    R5, R5
  0802FC2A  0026              MOVS    R6, #0
loc_802FC2C:
  ; XREF IN: 0x0802FC1C(Code_Near_Jump), 0x0802FC22(Code_Near_Jump)
  0802FC2C  102D              CMP     R5, #0x10
  0802FC2E  32D2              BCS     locret_802FC96  ; XREF OUT: 0x0802FC96:locret_802FC96
  0802FC30  8FB3              CBZ     R7, locret_802FC96  ; XREF OUT: 0x0802FC96:locret_802FC96
  0802FC32  0FF2B043          ADR.W   R3, unk_80300E4  ; XREF OUT: 0x080300E4:unk_80300E4
  0802FC36  03EBC603          ADD.W   R3, R3, R6,LSL#3
  0802FC3A  FB18              ADDS    R3, R7, R3
  0802FC3C  5B1E              SUBS    R3, R3, #1
  0802FC3E  002C              CMP     R4, #0
  0802FC40  D2B2              UXTB    R2, R2
  0802FC42  11D1              BNE     loc_802FC68  ; XREF OUT: 0x0802FC68:loc_802FC68
  0802FC44  0AB3              CBZ     R2, loc_802FC8A  ; XREF OUT: 0x0802FC8A:loc_802FC8A
  0802FC46  C826              MOVS    R6, #0xC8
  0802FC48  134F              LDR     R7, =unk_20000008  ; XREF OUT: 0x0802FC98:off_802FC98, 0x20000008:unk_20000008
  0802FC4A  06FB0576          MLA.W   R6, R6, R5, R7
  0802FC4E  8619              ADDS    R6, R0, R6
  0802FC50  1746              MOV     R7, R2
loc_802FC52:
  ; XREF IN: 0x0802FC64(Code_Near_Jump)
  0802FC52  96F800C0          LDRB.W  R12, [R6]
  0802FC56  93F800E0          LDRB.W  LR, [R3]
  0802FC5A  4EEA0C0C          ORR.W   R12, LR, R12
  0802FC5E  06F801CB          STRB.W  R12, [R6],#1
  0802FC62  7F1E              SUBS    R7, R7, #1
  0802FC64  F5D1              BNE     loc_802FC52  ; XREF OUT: 0x0802FC52:loc_802FC52
  0802FC66  10E0              B       loc_802FC8A  ; XREF OUT: 0x0802FC8A:loc_802FC8A
loc_802FC68:
  ; XREF IN: 0x0802FC42(Code_Near_Jump)
  0802FC68  7AB1              CBZ     R2, loc_802FC8A  ; XREF OUT: 0x0802FC8A:loc_802FC8A
  0802FC6A  C826              MOVS    R6, #0xC8
  0802FC6C  0A4F              LDR     R7, =unk_20000008  ; XREF OUT: 0x0802FC98:off_802FC98, 0x20000008:unk_20000008
  0802FC6E  06FB0576          MLA.W   R6, R6, R5, R7
  0802FC72  8619              ADDS    R6, R0, R6
  0802FC74  1746              MOV     R7, R2
loc_802FC76:
  ; XREF IN: 0x0802FC88(Code_Near_Jump)
  0802FC76  96F800C0          LDRB.W  R12, [R6]
  0802FC7A  93F800E0          LDRB.W  LR, [R3]
  0802FC7E  8EEA0C0C          EOR.W   R12, LR, R12
  0802FC82  06F801CB          STRB.W  R12, [R6],#1
  0802FC86  7F1E              SUBS    R7, R7, #1
  0802FC88  F5D1              BNE     loc_802FC76  ; XREF OUT: 0x0802FC76:loc_802FC76
loc_802FC8A:
  ; XREF IN: 0x0802FC44(Code_Near_Jump), 0x0802FC66(Code_Near_Jump), 0x0802FC68(Code_Near_Jump)
  0802FC8A  C9B2              UXTB    R1, R1
  0802FC8C  0929              CMP     R1, #9
  0802FC8E  2CBF              ITE CS
  0802FC90  0827              MOVCS   R7, #8
  0802FC92  0F46              MOVCC   R7, R1
  0802FC94  C6E7              B       loc_802FC24  ; XREF OUT: 0x0802FC24:loc_802FC24
locret_802FC96:
  ; XREF IN: 0x0802FC14(Code_Near_Jump), 0x0802FC2E(Code_Near_Jump), 0x0802FC30(Code_Near_Jump)
  0802FC96  F0BD              POP     {R4-R7,PC}
