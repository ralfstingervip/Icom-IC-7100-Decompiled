; ============================================================================
; Function: sub_8040AA8
; Address:  0x08040AA8 - 0x08040B16 (size=110 bytes, chunks=1)
; Callers (2):
;   <- 0x080321BC (sub_803217C) [Code_Near_Call]
;   <- 0x080321FC (sub_803217C) [Code_Near_Call]
; ============================================================================

sub_8040AA8:
  ; XREF IN: 0x080321BC(Code_Near_Call), 0x080321FC(Code_Near_Call)
  08040AA8  30B4              PUSH    {R4,R5}
  08040AAA  0168              LDR     R1, [R0]
  08040AAC  CB43              MVNS    R3, R1
  08040AAE  1C49              LDR     R1, =EXTI_IMR  ; XREF OUT: 0x08040B20:off_8040B20, 0x40010400:EXTI_IMR
  08040AB0  90F90620          LDRSB.W R2, [R0,#6]
  08040AB4  3AB3              CBZ     R2, loc_8040B06  ; XREF OUT: 0x08040B06:loc_8040B06
  08040AB6  0A46              MOV     R2, R1
  08040AB8  1468              LDR     R4, [R2]  ; XREF OUT: 0x40010400:EXTI_IMR
  08040ABA  2340              ANDS    R3, R4
  08040ABC  1360              STR     R3, [R2]  ; XREF OUT: 0x40010400:EXTI_IMR
  08040ABE  5368              LDR     R3, [R2,#(dword_40010404 - 0x40010400)]  ; XREF OUT: 0x40010404:dword_40010404
  08040AC0  0468              LDR     R4, [R0]
  08040AC2  A343              BICS    R3, R4
  08040AC4  5360              STR     R3, [R2,#(dword_40010404 - 0x40010400)]  ; XREF OUT: 0x40010404:dword_40010404
  08040AC6  90F90430          LDRSB.W R3, [R0,#4]
  08040ACA  CC18              ADDS    R4, R1, R3
  08040ACC  2368              LDR     R3, [R4]
  08040ACE  0568              LDR     R5, [R0]
  08040AD0  2B43              ORRS    R3, R5
  08040AD2  2360              STR     R3, [R4]
  08040AD4  9368              LDR     R3, [R2,#(dword_40010408 - 0x40010400)]  ; XREF OUT: 0x40010408:dword_40010408
  08040AD6  0468              LDR     R4, [R0]
  08040AD8  A343              BICS    R3, R4
  08040ADA  9360              STR     R3, [R2,#(dword_40010408 - 0x40010400)]  ; XREF OUT: 0x40010408:dword_40010408
  08040ADC  D368              LDR     R3, [R2,#(dword_4001040C - 0x40010400)]  ; XREF OUT: 0x4001040C:dword_4001040C
  08040ADE  0468              LDR     R4, [R0]
  08040AE0  A343              BICS    R3, R4
  08040AE2  D360              STR     R3, [R2,#(dword_4001040C - 0x40010400)]  ; XREF OUT: 0x4001040C:dword_4001040C
  08040AE4  90F90530          LDRSB.W R3, [R0,#5]
  08040AE8  0568              LDR     R5, [R0]
  08040AEA  102B              CMP     R3, #0x10
  08040AEC  07D1              BNE     loc_8040AFE  ; XREF OUT: 0x08040AFE:loc_8040AFE
  08040AEE  9168              LDR     R1, [R2,#(dword_40010408 - 0x40010400)]  ; XREF OUT: 0x40010408:dword_40010408
  08040AF0  2943              ORRS    R1, R5
  08040AF2  9160              STR     R1, [R2,#(dword_40010408 - 0x40010400)]  ; XREF OUT: 0x40010408:dword_40010408
  08040AF4  D168              LDR     R1, [R2,#(dword_4001040C - 0x40010400)]  ; XREF OUT: 0x4001040C:dword_4001040C
  08040AF6  0068              LDR     R0, [R0]
  08040AF8  0843              ORRS    R0, R1
  08040AFA  D060              STR     R0, [R2,#(dword_4001040C - 0x40010400)]  ; XREF OUT: 0x4001040C:dword_4001040C
  08040AFC  09E0              B       loc_8040B12  ; XREF OUT: 0x08040B12:loc_8040B12
loc_8040AFE:
  ; XREF IN: 0x08040AEC(Code_Near_Jump)
  08040AFE  CC18              ADDS    R4, R1, R3
  08040B00  2068              LDR     R0, [R4]
  08040B02  2843              ORRS    R0, R5
  08040B04  04E0              B       loc_8040B10  ; XREF OUT: 0x08040B10:loc_8040B10
loc_8040B06:
  ; XREF IN: 0x08040AB4(Code_Near_Jump)
  08040B06  90F90400          LDRSB.W R0, [R0,#4]
  08040B0A  0C18              ADDS    R4, R1, R0
  08040B0C  2068              LDR     R0, [R4]
  08040B0E  1840              ANDS    R0, R3
loc_8040B10:
  ; XREF IN: 0x08040B04(Code_Near_Jump)
  08040B10  2060              STR     R0, [R4]
loc_8040B12:
  ; XREF IN: 0x08040AFC(Code_Near_Jump)
  08040B12  30BC              POP     {R4,R5}
  08040B14  7047              BX      LR
