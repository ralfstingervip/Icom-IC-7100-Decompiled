; ============================================================================
; Function: sub_803005E
; Address:  0x0803005E - 0x080300E4 (size=134 bytes, chunks=1)
; Callers (14):
;   <- 0x0802E6EC (sub_802E524) [Code_Near_Call]
;   <- 0x0802F3E8 (sub_802F358) [Code_Near_Call]
;   <- 0x0802F414 (sub_802F358) [Code_Near_Call]
;   <- 0x0802F520 (sub_802F47E) [Code_Near_Call]
;   <- 0x08030158 (sub_8030124) [Code_Near_Call]
;   <- 0x0803016E (sub_8030124) [Code_Near_Jump]
;   <- 0x08031D6C (sub_8031CEE) [Code_Near_Call]
;   <- 0x0803A4C4 (sub_803A48C) [Code_Near_Call]
;   <- 0x0803ABE6 (sub_803ABC8) [Code_Near_Call]
;   <- 0x0803ABF4 (sub_803ABC8) [Code_Near_Call]
;   <- 0x0803AE70 (sub_803ADA8) [Code_Near_Call]
;   <- 0x0803B780 (sub_803B494) [Code_Near_Call]
;   <- 0x0803B7D2 (sub_803B494) [Code_Near_Call]
;   <- 0x08059F3A (sub_8059DDC) [Code_Near_Call]
; ============================================================================

sub_803005E:
  ; XREF IN: 0x0802E6EC(Code_Near_Call), 0x0802F3E8(Code_Near_Call), 0x0802F414(Code_Near_Call), 0x0802F520(Code_Near_Call), 0x08030158(Code_Near_Call), 0x0803016E(Code_Near_Jump), 0x08031D6C(Code_Near_Call), 0x0803A4C4(Code_Near_Call), ... (+6)
  0803005E  F0B4              PUSH    {R4-R7}
  08030060  CC08              LSRS    R4, R1, #3
  08030062  01F00705          AND.W   R5, R1, #7
  08030066  5E18              ADDS    R6, R3, R1
  08030068  B6B2              UXTH    R6, R6
  0803006A  812E              CMP     R6, #0x81
  0803006C  28BF              IT CS
  0803006E  C1F18003          RSBCS.W R3, R1, #0x80
  08030072  DBB2              UXTB    R3, R3
  08030074  5919              ADDS    R1, R3, R5
  08030076  89B2              UXTH    R1, R1
  08030078  0929              CMP     R1, #9
  0803007A  26BF              ITTE CS
  0803007C  C5F10806          RSBCS.W R6, R5, #8
  08030080  F6B2              UXTBCS  R6, R6
  08030082  1E46              MOVCC   R6, R3
  08030084  991B              SUBS    R1, R3, R6
  08030086  C828              CMP     R0, #0xC8
  08030088  2AD2              BCS     loc_80300E0  ; XREF OUT: 0x080300E0:loc_80300E0
  0803008A  8318              ADDS    R3, R0, R2
  0803008C  9BB2              UXTH    R3, R3
  0803008E  C82B              CMP     R3, #0xC8
  08030090  06D3              BCC     loc_80300A0  ; XREF OUT: 0x080300A0:loc_80300A0
  08030092  C0F1C802          RSB.W   R2, R0, #0xC8
  08030096  03E0              B       loc_80300A0  ; XREF OUT: 0x080300A0:loc_80300A0
loc_8030098:
  ; XREF IN: 0x080300DE(Code_Near_Jump)
  08030098  891B              SUBS    R1, R1, R6
  0803009A  641C              ADDS    R4, R4, #1
  0803009C  E4B2              UXTB    R4, R4
  0803009E  0025              MOVS    R5, #0
loc_80300A0:
  ; XREF IN: 0x08030090(Code_Near_Jump), 0x08030096(Code_Near_Jump)
  080300A0  102C              CMP     R4, #0x10
  080300A2  1DD2              BCS     loc_80300E0  ; XREF OUT: 0x080300E0:loc_80300E0
  080300A4  E6B1              CBZ     R6, loc_80300E0  ; XREF OUT: 0x080300E0:loc_80300E0
  080300A6  0FF23C03          ADR.W   R3, unk_80300E4  ; XREF OUT: 0x080300E4:unk_80300E4
  080300AA  03EBC503          ADD.W   R3, R3, R5,LSL#3
  080300AE  F318              ADDS    R3, R6, R3
  080300B0  13F8013C          LDRB.W  R3, [R3,#-1]
  080300B4  DB43              MVNS    R3, R3
  080300B6  D2B2              UXTB    R2, R2
  080300B8  62B1              CBZ     R2, loc_80300D4  ; XREF OUT: 0x080300D4:loc_80300D4
  080300BA  C825              MOVS    R5, #0xC8
  080300BC  DFF84065          LDR.W   R6, =unk_20000008  ; XREF OUT: 0x08030600:off_8030600, 0x20000008:unk_20000008
  080300C0  05FB0465          MLA.W   R5, R5, R4, R6
  080300C4  4519              ADDS    R5, R0, R5
  080300C6  1646              MOV     R6, R2
loc_80300C8:
  ; XREF IN: 0x080300D2(Code_Near_Jump)
  080300C8  2F78              LDRB    R7, [R5]
  080300CA  1F40              ANDS    R7, R3
  080300CC  05F8017B          STRB.W  R7, [R5],#1
  080300D0  761E              SUBS    R6, R6, #1
  080300D2  F9D1              BNE     loc_80300C8  ; XREF OUT: 0x080300C8:loc_80300C8
loc_80300D4:
  ; XREF IN: 0x080300B8(Code_Near_Jump)
  080300D4  C9B2              UXTB    R1, R1
  080300D6  0929              CMP     R1, #9
  080300D8  2CBF              ITE CS
  080300DA  0826              MOVCS   R6, #8
  080300DC  0E46              MOVCC   R6, R1
  080300DE  DBE7              B       loc_8030098  ; XREF OUT: 0x08030098:loc_8030098
loc_80300E0:
  ; XREF IN: 0x08030088(Code_Near_Jump), 0x080300A2(Code_Near_Jump), 0x080300A4(Code_Near_Jump)
  080300E0  F0BC              POP     {R4-R7}
  080300E2  7047              BX      LR
