; ============================================================================
; Function: sub_8066C2E
; Address:  0x08066C2E - 0x08066C4C (size=30 bytes, chunks=1)
; Callees (3):
;   -> 0x08030ABA (sub_8030ABA) [Code_Near_Call]
;   -> 0x08066A70 (sub_8066A70) [Code_Near_Call]
;   -> 0x08032DC8 (sub_8032DC8) [Code_Near_Call]
; ============================================================================

sub_8066C2E:
  ; XREF IN: 0x08066F58(Data_Offset)
  08066C2E  38B5              PUSH    {R3-R5,LR}
  08066C30  114C              LDR     R4, =dword_E000E280  ; XREF OUT: 0x08066C78:off_8066C78, 0xE000E280:dword_E000E280
  08066C32  4FF08055          MOV.W   R5, #0x10000000
loc_8066C36:
  ; XREF IN: 0x08066C4A(Code_Near_Jump)
  08066C36  C9F740FF          BL      sub_8030ABA  ; XREF OUT: 0x08030ABA:sub_8030ABA
  08066C3A  72B6              CPSID   I
  08066C3C  FFF718FF          BL      sub_8066A70  ; XREF OUT: 0x08066A70:sub_8066A70
  08066C40  2560              STR     R5, [R4]  ; XREF OUT: 0xE000E280:dword_E000E280
  08066C42  62B6              CPSIE   I
  08066C44  0120              MOVS    R0, #1
  08066C46  CCF7BFF8          BL      sub_8032DC8  ; XREF OUT: 0x08032DC8:sub_8032DC8
  08066C4A  F4E7              B       loc_8066C36  ; XREF OUT: 0x08066C36:loc_8066C36
