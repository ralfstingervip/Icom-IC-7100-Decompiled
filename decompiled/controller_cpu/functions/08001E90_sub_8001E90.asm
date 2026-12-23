; ============================================================================
; Function: sub_8001E90
; Address:  0x08001E90 - 0x0800203C (size=428 bytes, chunks=1)
; Callers (3):
;   <- 0x08001B06 (sub_8001AF4) [Code_Near_Call]
;   <- 0x080319F6 (sub_8031886) [Code_Near_Call]
;   <- 0x08032228 (sub_803217C) [Code_Near_Call]
; Callees (4):
;   -> 0x08001D00 (sub_8001D00) [Code_Near_Call]
;   -> 0x08001D12 (sub_8001D12) [Code_Near_Call]
;   -> 0x08001D12 (sub_8001D12) [Code_Near_Jump]
;   -> 0x08001D00 (sub_8001D00) [Code_Near_Jump]
; ============================================================================

sub_8001E90:
  ; XREF IN: 0x08001B06(Code_Near_Call), 0x080319F6(Code_Near_Call), 0x08032228(Code_Near_Call)
  08001E90  80B5              PUSH    {R7,LR}
  08001E92  DFF88015          LDR.W   R1, =unk_40012C00  ; XREF OUT: 0x08002414:off_8002414, 0x40012C00:unk_40012C00
  08001E96  8842              CMP     R0, R1
  08001E98  08D1              BNE     loc_8001EAC  ; XREF OUT: 0x08001EAC:loc_8001EAC
  08001E9A  0121              MOVS    R1, #1
  08001E9C  4FF40060          MOV.W   R0, #0x800
  08001EA0  FFF72EFF          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08001EA4  0021              MOVS    R1, #0
  08001EA6  4FF40060          MOV.W   R0, #0x800
  08001EAA  C3E0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8001EAC:
  ; XREF IN: 0x08001E98(Code_Near_Jump)
  08001EAC  B0F1804F          CMP.W   R0, #0x40000000
  08001EB0  06D1              BNE     loc_8001EC0  ; XREF OUT: 0x08001EC0:loc_8001EC0
  08001EB2  0121              MOVS    R1, #1
  08001EB4  0120              MOVS    R0, #1
  08001EB6  FFF72CFF          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001EBA  0021              MOVS    R1, #0
  08001EBC  0120              MOVS    R0, #1
  08001EBE  B5E0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001EC0:
  ; XREF IN: 0x08001EB0(Code_Near_Jump)
  08001EC0  DFF85415          LDR.W   R1, =TIM3_CR1  ; XREF OUT: 0x08002418:off_8002418, 0x40000400:TIM3_CR1
  08001EC4  8842              CMP     R0, R1
  08001EC6  06D1              BNE     loc_8001ED6  ; XREF OUT: 0x08001ED6:loc_8001ED6
  08001EC8  0121              MOVS    R1, #1
  08001ECA  0220              MOVS    R0, #2
  08001ECC  FFF721FF          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001ED0  0021              MOVS    R1, #0
  08001ED2  0220              MOVS    R0, #2
  08001ED4  AAE0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001ED6:
  ; XREF IN: 0x08001EC6(Code_Near_Jump)
  08001ED6  DFF84415          LDR.W   R1, =TIM4_CR1  ; XREF OUT: 0x0800241C:off_800241C, 0x40000800:TIM4_CR1
  08001EDA  8842              CMP     R0, R1
  08001EDC  06D1              BNE     loc_8001EEC  ; XREF OUT: 0x08001EEC:loc_8001EEC
  08001EDE  0121              MOVS    R1, #1
  08001EE0  0420              MOVS    R0, #4
  08001EE2  FFF716FF          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001EE6  0021              MOVS    R1, #0
  08001EE8  0420              MOVS    R0, #4
  08001EEA  9FE0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001EEC:
  ; XREF IN: 0x08001EDC(Code_Near_Jump)
  08001EEC  DFF83015          LDR.W   R1, =TIM5_CR1  ; XREF OUT: 0x08002420:off_8002420, 0x40000C00:TIM5_CR1
  08001EF0  8842              CMP     R0, R1
  08001EF2  06D1              BNE     loc_8001F02  ; XREF OUT: 0x08001F02:loc_8001F02
  08001EF4  0121              MOVS    R1, #1
  08001EF6  0820              MOVS    R0, #8
  08001EF8  FFF70BFF          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001EFC  0021              MOVS    R1, #0
  08001EFE  0820              MOVS    R0, #8
  08001F00  94E0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001F02:
  ; XREF IN: 0x08001EF2(Code_Near_Jump)
  08001F02  DFF82015          LDR.W   R1, =TIM6_CR1  ; XREF OUT: 0x08002424:off_8002424, 0x40001000:TIM6_CR1
  08001F06  8842              CMP     R0, R1
  08001F08  06D1              BNE     loc_8001F18  ; XREF OUT: 0x08001F18:loc_8001F18
  08001F0A  0121              MOVS    R1, #1
  08001F0C  1020              MOVS    R0, #0x10
  08001F0E  FFF700FF          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001F12  0021              MOVS    R1, #0
  08001F14  1020              MOVS    R0, #0x10
  08001F16  89E0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001F18:
  ; XREF IN: 0x08001F08(Code_Near_Jump)
  08001F18  DFF80C15          LDR.W   R1, =TIM7_CR1  ; XREF OUT: 0x08002428:off_8002428, 0x40001400:TIM7_CR1
  08001F1C  8842              CMP     R0, R1
  08001F1E  06D1              BNE     loc_8001F2E  ; XREF OUT: 0x08001F2E:loc_8001F2E
  08001F20  0121              MOVS    R1, #1
  08001F22  2020              MOVS    R0, #0x20 ; ' '
  08001F24  FFF7F5FE          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001F28  0021              MOVS    R1, #0
  08001F2A  2020              MOVS    R0, #0x20 ; ' '
  08001F2C  7EE0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001F2E:
  ; XREF IN: 0x08001F1E(Code_Near_Jump)
  08001F2E  DFF8FC14          LDR.W   R1, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  08001F32  8842              CMP     R0, R1
  08001F34  08D1              BNE     loc_8001F48  ; XREF OUT: 0x08001F48:loc_8001F48
  08001F36  0121              MOVS    R1, #1
  08001F38  4FF40050          MOV.W   R0, #0x2000
  08001F3C  FFF7E0FE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08001F40  0021              MOVS    R1, #0
  08001F42  4FF40050          MOV.W   R0, #0x2000
  08001F46  75E0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8001F48:
  ; XREF IN: 0x08001F34(Code_Near_Jump)
  08001F48  DFF8E414          LDR.W   R1, =unk_40014C00  ; XREF OUT: 0x08002430:off_8002430, 0x40014C00:unk_40014C00
  08001F4C  8842              CMP     R0, R1
  08001F4E  08D1              BNE     loc_8001F62  ; XREF OUT: 0x08001F62:loc_8001F62
  08001F50  0121              MOVS    R1, #1
  08001F52  4FF40020          MOV.W   R0, #0x80000
  08001F56  FFF7D3FE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08001F5A  0021              MOVS    R1, #0
  08001F5C  4FF40020          MOV.W   R0, #0x80000
  08001F60  68E0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8001F62:
  ; XREF IN: 0x08001F4E(Code_Near_Jump)
  08001F62  DFF8D014          LDR.W   R1, =unk_40015000  ; XREF OUT: 0x08002434:off_8002434, 0x40015000:unk_40015000
  08001F66  8842              CMP     R0, R1
  08001F68  08D1              BNE     loc_8001F7C  ; XREF OUT: 0x08001F7C:loc_8001F7C
  08001F6A  0121              MOVS    R1, #1
  08001F6C  4FF48010          MOV.W   R0, #0x100000
  08001F70  FFF7C6FE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08001F74  0021              MOVS    R1, #0
  08001F76  4FF48010          MOV.W   R0, #0x100000
  08001F7A  5BE0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8001F7C:
  ; XREF IN: 0x08001F68(Code_Near_Jump)
  08001F7C  DFF8B814          LDR.W   R1, =unk_40015400  ; XREF OUT: 0x08002438:off_8002438, 0x40015400:unk_40015400
  08001F80  8842              CMP     R0, R1
  08001F82  08D1              BNE     loc_8001F96  ; XREF OUT: 0x08001F96:loc_8001F96
  08001F84  0121              MOVS    R1, #1
  08001F86  4FF40010          MOV.W   R0, #0x200000
  08001F8A  FFF7B9FE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08001F8E  0021              MOVS    R1, #0
  08001F90  4FF40010          MOV.W   R0, #0x200000
  08001F94  4EE0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8001F96:
  ; XREF IN: 0x08001F82(Code_Near_Jump)
  08001F96  DFF8A414          LDR.W   R1, =unk_40001800  ; XREF OUT: 0x0800243C:off_800243C, 0x40001800:unk_40001800
  08001F9A  8842              CMP     R0, R1
  08001F9C  06D1              BNE     loc_8001FAC  ; XREF OUT: 0x08001FAC:loc_8001FAC
  08001F9E  0121              MOVS    R1, #1
  08001FA0  4020              MOVS    R0, #0x40 ; '@'
  08001FA2  FFF7B6FE          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001FA6  0021              MOVS    R1, #0
  08001FA8  4020              MOVS    R0, #0x40 ; '@'
  08001FAA  3FE0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001FAC:
  ; XREF IN: 0x08001F9C(Code_Near_Jump)
  08001FAC  DFF89014          LDR.W   R1, =unk_40001C00  ; XREF OUT: 0x08002440:off_8002440, 0x40001C00:unk_40001C00
  08001FB0  8842              CMP     R0, R1
  08001FB2  06D1              BNE     loc_8001FC2  ; XREF OUT: 0x08001FC2:loc_8001FC2
  08001FB4  0121              MOVS    R1, #1
  08001FB6  8020              MOVS    R0, #0x80
  08001FB8  FFF7ABFE          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001FBC  0021              MOVS    R1, #0
  08001FBE  8020              MOVS    R0, #0x80
  08001FC0  34E0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001FC2:
  ; XREF IN: 0x08001FB2(Code_Near_Jump)
  08001FC2  DFF88014          LDR.W   R1, =unk_40002000  ; XREF OUT: 0x08002444:off_8002444, 0x40002000:unk_40002000
  08001FC6  8842              CMP     R0, R1
  08001FC8  08D1              BNE     loc_8001FDC  ; XREF OUT: 0x08001FDC:loc_8001FDC
  08001FCA  0121              MOVS    R1, #1
  08001FCC  4FF48070          MOV.W   R0, #0x100
  08001FD0  FFF79FFE          BL      sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
  08001FD4  0021              MOVS    R1, #0
  08001FD6  4FF48070          MOV.W   R0, #0x100
  08001FDA  27E0              B       loc_800202C  ; XREF OUT: 0x0800202C:loc_800202C
loc_8001FDC:
  ; XREF IN: 0x08001FC8(Code_Near_Jump)
  08001FDC  DFF86814          LDR.W   R1, =unk_40014000  ; XREF OUT: 0x08002448:off_8002448, 0x40014000:unk_40014000
  08001FE0  8842              CMP     R0, R1
  08001FE2  08D1              BNE     loc_8001FF6  ; XREF OUT: 0x08001FF6:loc_8001FF6
  08001FE4  0121              MOVS    R1, #1
  08001FE6  4FF48030          MOV.W   R0, #0x10000
  08001FEA  FFF789FE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08001FEE  0021              MOVS    R1, #0
  08001FF0  4FF48030          MOV.W   R0, #0x10000
  08001FF4  1EE0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8001FF6:
  ; XREF IN: 0x08001FE2(Code_Near_Jump)
  08001FF6  DFF85414          LDR.W   R1, =unk_40014400  ; XREF OUT: 0x0800244C:off_800244C, 0x40014400:unk_40014400
  08001FFA  8842              CMP     R0, R1
  08001FFC  08D1              BNE     loc_8002010  ; XREF OUT: 0x08002010:loc_8002010
  08001FFE  0121              MOVS    R1, #1
  08002000  4FF40030          MOV.W   R0, #0x20000
  08002004  FFF77CFE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08002008  0021              MOVS    R1, #0
  0800200A  4FF40030          MOV.W   R0, #0x20000
  0800200E  11E0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
loc_8002010:
  ; XREF IN: 0x08001FFC(Code_Near_Jump)
  08002010  DFF83C14          LDR.W   R1, =unk_40014800  ; XREF OUT: 0x08002450:off_8002450, 0x40014800:unk_40014800
  08002014  8842              CMP     R0, R1
  08002016  08D1              BNE     locret_800202A  ; XREF OUT: 0x0800202A:locret_800202A
  08002018  0121              MOVS    R1, #1
  0800201A  4FF48020          MOV.W   R0, #0x40000
  0800201E  FFF76FFE          BL      sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
  08002022  0021              MOVS    R1, #0
  08002024  4FF48020          MOV.W   R0, #0x40000
  08002028  04E0              B       loc_8002034  ; XREF OUT: 0x08002034:loc_8002034
locret_800202A:
  ; XREF IN: 0x08002016(Code_Near_Jump)
  0800202A  01BD              POP     {R0,PC}
loc_800202C:
  ; XREF IN: 0x08001EBE(Code_Near_Jump), 0x08001ED4(Code_Near_Jump), 0x08001EEA(Code_Near_Jump), 0x08001F00(Code_Near_Jump), 0x08001F16(Code_Near_Jump), 0x08001F2C(Code_Near_Jump), 0x08001FAA(Code_Near_Jump), 0x08001FC0(Code_Near_Jump), ... (+1)
  0800202C  BDE80440          POP.W   {R2,LR}
  08002030  FFF76FBE          B.W     sub_8001D12  ; XREF OUT: 0x08001D12:sub_8001D12
loc_8002034:
  ; XREF IN: 0x08001EAA(Code_Near_Jump), 0x08001F46(Code_Near_Jump), 0x08001F60(Code_Near_Jump), 0x08001F7A(Code_Near_Jump), 0x08001F94(Code_Near_Jump), 0x08001FF4(Code_Near_Jump), 0x0800200E(Code_Near_Jump), 0x08002028(Code_Near_Jump)
  08002034  BDE80440          POP.W   {R2,LR}
  08002038  FFF762BE          B.W     sub_8001D00  ; XREF OUT: 0x08001D00:sub_8001D00
