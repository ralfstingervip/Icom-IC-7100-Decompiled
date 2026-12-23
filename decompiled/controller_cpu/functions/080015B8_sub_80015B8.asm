; ============================================================================
; Function: sub_80015B8
; Address:  0x080015B8 - 0x08001642 (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0x080024DA (sub_80024CC) [Code_Near_Call]
; Callees (6):
;   -> 0x0800157C (sub_800157C) [Code_Near_Call]
;   -> 0x08001B6C (sub_8001B6C) [Code_Near_Call]
;   -> 0x08001AF4 (sub_8001AF4) [Code_Near_Call]
;   -> 0x08001BDC (sub_8001BDC) [Code_Near_Call]
;   -> 0x0800151A (sub_800151A) [Code_Near_Call]
;   -> 0x08066C4E (FwTrailer_Entry) [Code_Near_Call]
; ============================================================================

sub_80015B8:
  ; XREF IN: 0x080024DA(Code_Near_Call)
  080015B8  10B5              PUSH    {R4,LR}
  080015BA  2E48              LDR     R0, =dword_E000E004  ; XREF OUT: 0x08001674:off_8001674, 0xE000E004:dword_E000E004
  080015BC  0068              LDR     R0, [R0]  ; XREF OUT: 0xE000E004:dword_E000E004
  080015BE  401C              ADDS    R0, R0, #1
  080015C0  0128              CMP     R0, #1
  080015C2  0ADB              BLT     loc_80015DA  ; XREF OUT: 0x080015DA:loc_80015DA
  080015C4  2C49              LDR     R1, =NVIC_ICER0  ; XREF OUT: 0x08001678:off_8001678, 0xE000E180:NVIC_ICER0
  080015C6  2D4A              LDR     R2, =dword_E000E280  ; XREF OUT: 0x0800167C:off_800167C, 0xE000E280:dword_E000E280
  080015C8  0346              MOV     R3, R0
  080015CA  4FF0FF34          MOV.W   R4, #0xFFFFFFFF
loc_80015CE:
  ; XREF IN: 0x080015D8(Code_Near_Jump)
  080015CE  41F8044B          STR.W   R4, [R1],#4
  080015D2  42F8044B          STR.W   R4, [R2],#4
  080015D6  5B1E              SUBS    R3, R3, #1
  080015D8  F9D1              BNE     loc_80015CE  ; XREF OUT: 0x080015CE:loc_80015CE
loc_80015DA:
  ; XREF IN: 0x080015C2(Code_Near_Jump)
  080015DA  C000              LSLS    R0, R0, #3
  080015DC  0128              CMP     R0, #1
  080015DE  06DB              BLT     loc_80015EE  ; XREF OUT: 0x080015EE:loc_80015EE
  080015E0  2749              LDR     R1, =NVIC_IPR0  ; XREF OUT: 0x08001680:off_8001680, 0xE000E400:NVIC_IPR0
  080015E2  4FF0FF34          MOV.W   R4, #0xFFFFFFFF
loc_80015E6:
  ; XREF IN: 0x080015EC(Code_Near_Jump)
  080015E6  41F8044B          STR.W   R4, [R1],#4
  080015EA  401E              SUBS    R0, R0, #1
  080015EC  FBD1              BNE     loc_80015E6  ; XREF OUT: 0x080015E6:loc_80015E6
loc_80015EE:
  ; XREF IN: 0x080015DE(Code_Near_Jump)
  080015EE  1A48              LDR     R0, =SCB_VTOR  ; XREF OUT: 0x08001658:off_8001658, 0xE000ED08:SCB_VTOR
  080015F0  2449              LDR     R1, =0x5FA0300  ; XREF OUT: 0x08001684:dword_8001684
  080015F2  4160              STR     R1, [R0,#(SCB_AIRCR - 0xE000ED08)]  ; XREF OUT: 0xE000ED0C:SCB_AIRCR
  080015F4  1949              LDR     R1, =Boot_VectorTable  ; XREF OUT: 0x08000000:Boot_VectorTable, 0x0800165C:off_800165C
  080015F6  0160              STR     R1, [R0]  ; XREF OUT: 0xE000ED08:SCB_VTOR
  080015F8  0021              MOVS    R1, #0
  080015FA  0161              STR     R1, [R0,#(SCB_SHPR1 - 0xE000ED08)]  ; XREF OUT: 0xE000ED18:SCB_SHPR1
  080015FC  4161              STR     R1, [R0,#(SCB_SHPR2 - 0xE000ED08)]  ; XREF OUT: 0xE000ED1C:SCB_SHPR2
  080015FE  8161              STR     R1, [R0,#(SCB_SHPR3 - 0xE000ED08)]  ; XREF OUT: 0xE000ED20:SCB_SHPR3
  08001600  C168              LDR     R1, [R0,#(SCB_CCR - 0xE000ED08)]  ; XREF OUT: 0xE000ED14:SCB_CCR
  08001602  4FF40072          MOV.W   R2, #0x200
  08001606  1143              ORRS    R1, R2
  08001608  C160              STR     R1, [R0,#(SCB_CCR - 0xE000ED08)]  ; XREF OUT: 0xE000ED14:SCB_CCR
  0800160A  FFF7B7FF          BL      sub_800157C  ; XREF OUT: 0x0800157C:sub_800157C
  0800160E  1E48              LDR     R0, =dword_20000000  ; XREF OUT: 0x08001688:off_8001688, 0x20000000:dword_20000000
  08001610  1E49              LDR     R1, =unk_20013800  ; XREF OUT: 0x0800168C:off_800168C, 0x20013800:unk_20013800
  08001612  8842              CMP     R0, R1
  08001614  04D2              BCS     loc_8001620  ; XREF OUT: 0x08001620:loc_8001620
loc_8001616:
  ; XREF IN: 0x0800161E(Code_Near_Jump)
  08001616  0022              MOVS    R2, #0
  08001618  00F8012B          STRB.W  R2, [R0],#1
  0800161C  8842              CMP     R0, R1
  0800161E  FAD3              BCC     loc_8001616  ; XREF OUT: 0x08001616:loc_8001616
loc_8001620:
  ; XREF IN: 0x08001614(Code_Near_Jump)
  08001620  1B4C              LDR     R4, =FwTrailer_EntryPtr  ; XREF OUT: 0x08001690:off_8001690, 0x080BF7FC:FwTrailer_EntryPtr
  08001622  2068              LDR     R0, [R4]; FwTrailer_Entry  ; XREF OUT: 0x08066C4F, 0x080BF7FC:FwTrailer_EntryPtr
  08001624  10F1010F          CMN.W   R0, #1
  08001628  07D1              BNE     loc_800163A  ; XREF OUT: 0x0800163A:loc_800163A
  0800162A  00F09FFA          BL      sub_8001B6C  ; XREF OUT: 0x08001B6C:sub_8001B6C
  0800162E  00F061FA          BL      sub_8001AF4  ; XREF OUT: 0x08001AF4:sub_8001AF4
  08001632  00F0D3FA          BL      sub_8001BDC  ; XREF OUT: 0x08001BDC:sub_8001BDC
  08001636  FFF770FF          BL      sub_800151A  ; XREF OUT: 0x0800151A:sub_800151A
loc_800163A:
  ; XREF IN: 0x08001628(Code_Near_Jump)
  0800163A  2068              LDR     R0, [R4]; FwTrailer_Entry  ; XREF OUT: 0x08066C4F, 0x080BF7FC:FwTrailer_EntryPtr
  0800163C  8047              BLX     R0; FwTrailer_Entry  ; XREF OUT: 0x08066C4E:FwTrailer_Entry
  0800163E  0020              MOVS    R0, #0
  08001640  10BD              POP     {R4,PC}
