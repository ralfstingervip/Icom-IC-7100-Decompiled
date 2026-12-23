; ============================================================================
; Function: sub_8030688
; Address:  0x08030688 - 0x080306FE (size=118 bytes, chunks=1)
; Callers (60):
;   <- 0x0802E368 (sub_802E2C4) [Code_Near_Call]
;   <- 0x0802E372 (sub_802E2C4) [Code_Near_Call]
;   <- 0x0802EDC6 (sub_802ED60) [Code_Near_Call]
;   <- 0x0802EDF6 (sub_802ED60) [Code_Near_Call]
;   <- 0x0802FCB4 (sub_802FC9C) [Code_Near_Call]
;   <- 0x08031E02 (sub_8031DD8) [Code_Near_Call]
;   <- 0x08031E46 (sub_8031DD8) [Code_Near_Call]
;   <- 0x08032A0A (sub_8032960) [Code_Near_Call]
;   <- 0x08032B1E (sub_8032A94) [Code_Near_Call]
;   <- 0x08032B4E (sub_8032B38) [Code_Near_Call]
;   <- 0x08032C2A (sub_8032B8C) [Code_Near_Call]
;   <- 0x08034BCC (sub_80348F4) [Code_Near_Call]
;   <- 0x08034C28 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034F60 (sub_8034ED4) [Code_Near_Call]
;   <- 0x080350FE (sub_8035074) [Code_Near_Call]
;   <- 0x08035EDC (sub_8035E50) [Code_Near_Call]
;   <- 0x08036026 (sub_8035E50) [Code_Near_Call]
;   <- 0x0803643C (sub_8036142) [Code_Near_Call]
;   <- 0x08036B6A (sub_8036142) [Code_Near_Call]
;   <- 0x08037828 (sub_8036142) [Code_Near_Call]
;   <- 0x08037938 (sub_8036142) [Code_Near_Call]
;   <- 0x08037ABC (sub_8036142) [Code_Near_Call]
;   <- 0x08037E44 (sub_8036142) [Code_Near_Call]
;   <- 0x08038204 (sub_8036142) [Code_Near_Call]
;   <- 0x0803857E (sub_8036142) [Code_Near_Call]
;   <- 0x080385C6 (sub_8036142) [Code_Near_Call]
;   <- 0x08038E5C (sub_8036142) [Code_Near_Call]
;   <- 0x0803AD0C (sub_803AC68) [Code_Near_Call]
;   <- 0x0803AD1C (sub_803AC68) [Code_Near_Call]
;   <- 0x0803AD60 (sub_803AC68) [Code_Near_Call]
;   <- 0x0803B20E (sub_803B1EC) [Code_Near_Call]
;   <- 0x0803B220 (sub_803B1EC) [Code_Near_Call]
;   <- 0x0803B230 (sub_803B1EC) [Code_Near_Call]
;   <- 0x0803CB9A (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CBB2 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CBCC (sub_803CA42) [Code_Near_Call]
;   <- 0x0803DD1A (sub_803DCB4) [Code_Near_Call]
;   <- 0x0803DD4C (sub_803DCB4) [Code_Near_Call]
;   <- 0x0803DDAE (sub_803DCB4) [Code_Near_Call]
;   <- 0x0803DF64 (sub_803DEE4) [Code_Near_Call]
;   <- 0x0803EC28 (sub_803EC18) [Code_Near_Call]
;   <- 0x080409BA (sub_80409A8) [Code_Near_Call]
;   <- 0x08043A86 (sub_8043A00) [Code_Near_Call]
;   <- 0x08057D06 (sub_8057A7A) [Code_Near_Call]
;   <- 0x08058A00 (sub_80587A8) [Code_Near_Call]
;   <- 0x08058A82 (sub_80587A8) [Code_Near_Call]
;   <- 0x0805CF68 (sub_805CF54) [Code_Near_Call]
;   <- 0x0805F920 (sub_805F8E2) [Code_Near_Call]
;   <- 0x08060D4A (sub_8060D34) [Code_Near_Call]
;   <- 0x080643D8 (sub_80643B8) [Code_Near_Call]
;   ... (10 more callers)
; ============================================================================

sub_8030688:
  ; XREF IN: 0x0802E372(Code_Near_Call), 0x0802FCB4(Code_Near_Call), 0x08031E02(Code_Near_Call), 0x08031E46(Code_Near_Call), 0x08032A0A(Code_Near_Call), 0x08032B1E(Code_Near_Call), 0x08032B4E(Code_Near_Call), 0x08032C2A(Code_Near_Call), ... (+39)
  08030688  62B3              CBZ     R2, locret_80306E4  ; XREF OUT: 0x080306E4:locret_80306E4
  0803068A  8B07              LSLS    R3, R1, #0x1E
  0803068C  08D0              BEQ     loc_80306A0  ; XREF OUT: 0x080306A0:loc_80306A0
loc_803068E:
  ; XREF IN: 0x0803069E(Code_Near_Jump)
  0803068E  521E              SUBS    R2, R2, #1
  08030690  11F8013B          LDRB.W  R3, [R1],#1
  08030694  00F8013B          STRB.W  R3, [R0],#1
  08030698  00F02480          BEQ.W   locret_80306E4  ; XREF OUT: 0x080306E4:locret_80306E4
  0803069C  8B07              LSLS    R3, R1, #0x1E
  0803069E  F6D1              BNE     loc_803068E  ; XREF OUT: 0x0803068E:loc_803068E
loc_80306A0:
  ; XREF IN: 0x0803068C(Code_Near_Jump)
  080306A0  8307              LSLS    R3, R0, #0x1E
  080306A2  40F02080          BNE.W   loc_80306E6  ; XREF OUT: 0x080306E6:loc_80306E6
  080306A6  00BF              NOP
loc_80306A8:
  ; XREF IN: 0x0802E368(Code_Near_Call), 0x0802EDC6(Code_Near_Call), 0x0802EDF6(Code_Near_Call), 0x08034BCC(Code_Near_Call), 0x08034C28(Code_Near_Call), 0x08037E44(Code_Near_Call), 0x0803EC28(Code_Near_Call), 0x080409BA(Code_Near_Call), ... (+5)
  080306A8  103A              SUBS    R2, #0x10
  080306AA  07D3              BCC     loc_80306BC  ; XREF OUT: 0x080306BC:loc_80306BC
  080306AC  30B4              PUSH    {R4,R5}
loc_80306AE:
  ; XREF IN: 0x080306B8(Code_Near_Jump)
  080306AE  B1E83810          LDM.W   R1!, {R3-R5,R12}
  080306B2  103A              SUBS    R2, #0x10
  080306B4  A0E83810          STM.W   R0!, {R3-R5,R12}
  080306B8  F9D2              BCS     loc_80306AE  ; XREF OUT: 0x080306AE:loc_80306AE
  080306BA  30BC              POP     {R4,R5}
loc_80306BC:
  ; XREF IN: 0x080306AA(Code_Near_Jump)
  080306BC  5307              LSLS    R3, R2, #0x1D
  080306BE  24BF              ITT CS
  080306C0  B1E80810          LDMCS.W R1!, {R3,R12}
  080306C4  A0E80810          STMCS.W R0!, {R3,R12}
loc_80306C8:
  ; XREF IN: 0x080306FC(Code_Near_Jump)
  080306C8  44BF              ITT MI
  080306CA  51F8043B          LDRMI.W R3, [R1],#4
  080306CE  40F8043B          STRMI.W R3, [R0],#4
  080306D2  D207              LSLS    R2, R2, #0x1F
  080306D4  24BF              ITT CS
  080306D6  31F8022B          LDRHCS.W R2, [R1],#2
  080306DA  20F8022B          STRHCS.W R2, [R0],#2
  080306DE  44BF              ITT MI
  080306E0  0B78              LDRBMI  R3, [R1]
  080306E2  0370              STRBMI  R3, [R0]
locret_80306E4:
  ; XREF IN: 0x08030688(Code_Near_Jump), 0x08030698(Code_Near_Jump)
  080306E4  7047              BX      LR
loc_80306E6:
  ; XREF IN: 0x080306A2(Code_Near_Jump)
  080306E6  083A              SUBS    R2, #8
  080306E8  07D3              BCC     loc_80306FA  ; XREF OUT: 0x080306FA:loc_80306FA
loc_80306EA:
  ; XREF IN: 0x080306F8(Code_Near_Jump)
  080306EA  B1E80810          LDM.W   R1!, {R3,R12}
  080306EE  083A              SUBS    R2, #8
  080306F0  40F8043B          STR.W   R3, [R0],#4
  080306F4  40F804CB          STR.W   R12, [R0],#4
  080306F8  F7D2              BCS     loc_80306EA  ; XREF OUT: 0x080306EA:loc_80306EA
loc_80306FA:
  ; XREF IN: 0x080306E8(Code_Near_Jump)
  080306FA  5307              LSLS    R3, R2, #0x1D
  080306FC  E4E7              B       loc_80306C8  ; XREF OUT: 0x080306C8:loc_80306C8
