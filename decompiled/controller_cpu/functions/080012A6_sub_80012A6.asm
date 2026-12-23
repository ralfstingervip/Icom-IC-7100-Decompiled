; ============================================================================
; Function: sub_80012A6
; Address:  0x080012A6 - 0x0800131C (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0x080013E6 (sub_8001348) [Code_Near_Call]
; Callees (1):
;   -> 0x08001118 (sub_8001118) [Code_Near_Call]
; Strings referenced (4):
;   0x080016A0: 'P-SCAN ON'
;   0x08001894: 'CTCSS AGC'
;   0x080016AC: 'TSQL DTCS'
;   0x080016B8: 'CTCSS AGC'
; ============================================================================

sub_80012A6:
  ; XREF IN: 0x080013E6(Code_Near_Call)
  080012A6  38B5              PUSH    {R3-R5,LR}
  080012A8  0400              MOVS    R4, R0
  080012AA  0025              MOVS    R5, #0
  080012AC  DFF89803          LDR.W   R0, =unk_80010DC  ; XREF OUT: 0x080010DC:unk_80010DC, 0x08001648:off_8001648
  080012B0  2178              LDRB    R1, [R4]
  080012B2  6329              CMP     R1, #0x63 ; 'c'
  080012B4  08D0              BEQ     loc_80012C8  ; XREF OUT: 0x080012C8:loc_80012C8
  080012B6  0A22              MOVS    R2, #0xA
  080012B8  0FF2E431          ADR.W   R1, aPScanOn; "P-SCAN ON"  ; XREF OUT: 0x080016A0:aPScanOn
  080012BC  0FF2D450          ADR.W   R0, aCtcssAgc; "CTCSS AGC"  ; XREF OUT: 0x08001894:aCtcssAgc
  080012C0  FFF72AFF          BL      sub_8001118  ; XREF OUT: 0x08001118:sub_8001118
  080012C4  0028              CMP     R0, #0
  080012C6  02D1              BNE     loc_80012CE  ; XREF OUT: 0x080012CE:loc_80012CE
loc_80012C8:
  ; XREF IN: 0x080012B4(Code_Near_Jump)
  080012C8  6320              MOVS    R0, #0x63 ; 'c'
  080012CA  2070              STRB    R0, [R4]
  080012CC  1FE0              B       loc_800130E  ; XREF OUT: 0x0800130E:loc_800130E
loc_80012CE:
  ; XREF IN: 0x080012C6(Code_Near_Jump)
  080012CE  2078              LDRB    R0, [R4]
  080012D0  1428              CMP     R0, #0x14
  080012D2  0BD1              BNE     loc_80012EC  ; XREF OUT: 0x080012EC:loc_80012EC
  080012D4  0A22              MOVS    R2, #0xA
  080012D6  0FF2D431          ADR.W   R1, aTsqlDtcs; "TSQL DTCS"  ; XREF OUT: 0x080016AC:aTsqlDtcs
  080012DA  0FF2B850          ADR.W   R0, aCtcssAgc; "CTCSS AGC"  ; XREF OUT: 0x08001894:aCtcssAgc
  080012DE  FFF71BFF          BL      sub_8001118  ; XREF OUT: 0x08001118:sub_8001118
  080012E2  0028              CMP     R0, #0
  080012E4  02D1              BNE     loc_80012EC  ; XREF OUT: 0x080012EC:loc_80012EC
  080012E6  1420              MOVS    R0, #0x14
  080012E8  2070              STRB    R0, [R4]
  080012EA  10E0              B       loc_800130E  ; XREF OUT: 0x0800130E:loc_800130E
loc_80012EC:
  ; XREF IN: 0x080012D2(Code_Near_Jump), 0x080012E4(Code_Near_Jump)
  080012EC  2078              LDRB    R0, [R4]
  080012EE  1E28              CMP     R0, #0x1E
  080012F0  0BD1              BNE     loc_800130A  ; XREF OUT: 0x0800130A:loc_800130A
  080012F2  0A22              MOVS    R2, #0xA
  080012F4  0FF2C031          ADR.W   R1, aCtcssAgc_0; "CTCSS AGC"  ; XREF OUT: 0x080016B8:aCtcssAgc_0
  080012F8  0FF29850          ADR.W   R0, aCtcssAgc; "CTCSS AGC"  ; XREF OUT: 0x08001894:aCtcssAgc
  080012FC  FFF70CFF          BL      sub_8001118  ; XREF OUT: 0x08001118:sub_8001118
  08001300  0028              CMP     R0, #0
  08001302  02D1              BNE     loc_800130A  ; XREF OUT: 0x0800130A:loc_800130A
  08001304  1E20              MOVS    R0, #0x1E
  08001306  2070              STRB    R0, [R4]
  08001308  01E0              B       loc_800130E  ; XREF OUT: 0x0800130E:loc_800130E
loc_800130A:
  ; XREF IN: 0x080012F0(Code_Near_Jump), 0x08001302(Code_Near_Jump)
  0800130A  0A20              MOVS    R0, #0xA
  0800130C  2070              STRB    R0, [R4]
loc_800130E:
  ; XREF IN: 0x080012CC(Code_Near_Jump), 0x080012EA(Code_Near_Jump), 0x08001308(Code_Near_Jump)
  0800130E  2078              LDRB    R0, [R4]
  08001310  0A28              CMP     R0, #0xA
  08001312  00D1              BNE     loc_8001316  ; XREF OUT: 0x08001316:loc_8001316
  08001314  0125              MOVS    R5, #1
loc_8001316:
  ; XREF IN: 0x08001312(Code_Near_Jump)
  08001316  2800              MOVS    R0, R5
  08001318  C0B2              UXTB    R0, R0
  0800131A  32BD              POP     {R1,R4,R5,PC}
