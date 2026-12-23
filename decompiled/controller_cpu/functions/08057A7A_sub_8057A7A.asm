; ============================================================================
; Function: sub_8057A7A
; Address:  0x08057A7A - 0x08057EE4 (size=1130 bytes, chunks=1)
; Callees (8):
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A884 (sub_803A884) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; Strings referenced (2):
;   0x08057F08: '6.25k'
;   0x08057F10: '12.5k'
; ============================================================================

sub_8057A7A:
  ; XREF IN: 0x08040854(Data_Offset)
  08057A7A  2DE9F04F          PUSH.W  {R4-R11,LR}
  08057A7E  99B0              SUB     SP, SP, #0x64
  08057A80  4F22              MOVS    R2, #0x4F ; 'O'
  08057A82  3121              MOVS    R1, #0x31 ; '1'
  08057A84  0020              MOVS    R0, #0
  08057A86  D7F738FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057A8A  4F22              MOVS    R2, #0x4F ; 'O'
  08057A8C  3121              MOVS    R1, #0x31 ; '1'
  08057A8E  3020              MOVS    R0, #0x30 ; '0'
  08057A90  D7F733FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057A94  4F22              MOVS    R2, #0x4F ; 'O'
  08057A96  3121              MOVS    R1, #0x31 ; '1'
  08057A98  6020              MOVS    R0, #0x60 ; '`'
  08057A9A  D7F72EFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057A9E  4F22              MOVS    R2, #0x4F ; 'O'
  08057AA0  3121              MOVS    R1, #0x31 ; '1'
  08057AA2  9020              MOVS    R0, #0x90
  08057AA4  D7F729FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057AA8  4F22              MOVS    R2, #0x4F ; 'O'
  08057AAA  3121              MOVS    R1, #0x31 ; '1'
  08057AAC  9520              MOVS    R0, #0x95
  08057AAE  D7F724FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057AB2  4F22              MOVS    R2, #0x4F ; 'O'
  08057AB4  3121              MOVS    R1, #0x31 ; '1'
  08057AB6  C720              MOVS    R0, #0xC7
  08057AB8  D7F71FFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057ABC  C822              MOVS    R2, #0xC8
  08057ABE  3121              MOVS    R1, #0x31 ; '1'
  08057AC0  0020              MOVS    R0, #0
  08057AC2  D7F7F3F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057AC6  9122              MOVS    R2, #0x91
  08057AC8  4B21              MOVS    R1, #0x4B ; 'K'
  08057ACA  0020              MOVS    R0, #0
  08057ACC  D7F7EEF9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057AD0  9122              MOVS    R2, #0x91
  08057AD2  6521              MOVS    R1, #0x65 ; 'e'
  08057AD4  0020              MOVS    R0, #0
  08057AD6  D7F7E9F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057ADA  C822              MOVS    R2, #0xC8
  08057ADC  7F21              MOVS    R1, #0x7F
  08057ADE  0020              MOVS    R0, #0
  08057AE0  D7F7E4F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057AE4  0320              MOVS    R0, #3
  08057AE6  8DF80C00          STRB.W  R0, [SP,#0x88+var_7C]
  08057AEA  0120              MOVS    R0, #1
  08057AEC  8DF81500          STRB.W  R0, [SP,#0x88+var_73]
  08057AF0  0020              MOVS    R0, #0
  08057AF2  8DF81600          STRB.W  R0, [SP,#0x88+var_72]
  08057AF6  02A8              ADD     R0, SP, #0x88+var_80
  08057AF8  0021              MOVS    R1, #0
  08057AFA  0160              STR     R1, [R0]
  08057AFC  DFF8A44C          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080587A4:off_80587A4, 0x20001044:unk_20001044
  08057B00  04F29705          ADDW    R5, R4, #0x97
  08057B04  E87E              LDRB    R0, [R5,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08057B06  0028              CMP     R0, #0
  08057B08  40F0A880          BNE.W   loc_8057C5C  ; XREF OUT: 0x08057C5C:loc_8057C5C
  08057B0C  0120              MOVS    R0, #1
  08057B0E  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057B12  3920              MOVS    R0, #0x39 ; '9'
  08057B14  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057B18  2F20              MOVS    R0, #0x2F ; '/'
  08057B1A  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057B1E  0FF2E030          ADR.W   R0, unk_8057F00  ; XREF OUT: 0x08057F00:unk_8057F00
  08057B22  0490              STR     R0, [SP,#0x88+var_78]
  08057B24  0420              MOVS    R0, #4
  08057B26  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057B2A  0022              MOVS    R2, #0
  08057B2C  03A9              ADD     R1, SP, #0x88+var_7C
  08057B2E  02A8              ADD     R0, SP, #0x88+var_80
  08057B30  E2F750FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057B34  3120              MOVS    R0, #0x31 ; '1'
  08057B36  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057B3A  3920              MOVS    R0, #0x39 ; '9'
  08057B3C  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057B40  2F20              MOVS    R0, #0x2F ; '/'
  08057B42  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057B46  E7A0              ADR     R0, unk_8057EE4  ; XREF OUT: 0x08057EE4:unk_8057EE4
  08057B48  0490              STR     R0, [SP,#0x88+var_78]
  08057B4A  0220              MOVS    R0, #2
  08057B4C  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057B50  0022              MOVS    R2, #0
  08057B52  03A9              ADD     R1, SP, #0x88+var_7C
  08057B54  02A8              ADD     R0, SP, #0x88+var_80
  08057B56  E2F73DFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057B5A  6120              MOVS    R0, #0x61 ; 'a'
  08057B5C  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057B60  3920              MOVS    R0, #0x39 ; '9'
  08057B62  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057B66  2F20              MOVS    R0, #0x2F ; '/'
  08057B68  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057B6C  DEA0              ADR     R0, unk_8057EE8  ; XREF OUT: 0x08057EE8:unk_8057EE8
  08057B6E  0490              STR     R0, [SP,#0x88+var_78]
  08057B70  0220              MOVS    R0, #2
  08057B72  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057B76  0022              MOVS    R2, #0
  08057B78  03A9              ADD     R1, SP, #0x88+var_7C
  08057B7A  02A8              ADD     R0, SP, #0x88+var_80
  08057B7C  E2F72AFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057B80  0120              MOVS    R0, #1
  08057B82  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057B86  5320              MOVS    R0, #0x53 ; 'S'
  08057B88  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057B8C  2F20              MOVS    R0, #0x2F ; '/'
  08057B8E  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057B92  0FF27430          ADR.W   R0, a625k; "6.25k"  ; XREF OUT: 0x08057F08:a625k
  08057B96  0490              STR     R0, [SP,#0x88+var_78]
  08057B98  0520              MOVS    R0, #5
  08057B9A  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057B9E  0022              MOVS    R2, #0
  08057BA0  03A9              ADD     R1, SP, #0x88+var_7C
  08057BA2  02A8              ADD     R0, SP, #0x88+var_80
  08057BA4  E2F716FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057BA8  3120              MOVS    R0, #0x31 ; '1'
  08057BAA  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057BAE  5320              MOVS    R0, #0x53 ; 'S'
  08057BB0  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057BB4  2F20              MOVS    R0, #0x2F ; '/'
  08057BB6  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057BBA  CCA0              ADR     R0, unk_8057EEC  ; XREF OUT: 0x08057EEC:unk_8057EEC
  08057BBC  0490              STR     R0, [SP,#0x88+var_78]
  08057BBE  0220              MOVS    R0, #2
  08057BC0  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057BC4  0022              MOVS    R2, #0
  08057BC6  03A9              ADD     R1, SP, #0x88+var_7C
  08057BC8  02A8              ADD     R0, SP, #0x88+var_80
  08057BCA  E2F703FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057BCE  6120              MOVS    R0, #0x61 ; 'a'
  08057BD0  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057BD4  5320              MOVS    R0, #0x53 ; 'S'
  08057BD6  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057BDA  2F20              MOVS    R0, #0x2F ; '/'
  08057BDC  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057BE0  C3A0              ADR     R0, unk_8057EF0  ; XREF OUT: 0x08057EF0:unk_8057EF0
  08057BE2  0490              STR     R0, [SP,#0x88+var_78]
  08057BE4  0320              MOVS    R0, #3
  08057BE6  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057BEA  0022              MOVS    R2, #0
  08057BEC  03A9              ADD     R1, SP, #0x88+var_7C
  08057BEE  02A8              ADD     R0, SP, #0x88+var_80
  08057BF0  E2F7F0FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057BF4  0120              MOVS    R0, #1
  08057BF6  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057BFA  6D20              MOVS    R0, #0x6D ; 'm'
  08057BFC  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057C00  2F20              MOVS    R0, #0x2F ; '/'
  08057C02  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057C06  0FF20830          ADR.W   R0, a125k; "12.5k"  ; XREF OUT: 0x08057F10:a125k
  08057C0A  0490              STR     R0, [SP,#0x88+var_78]
  08057C0C  0520              MOVS    R0, #5
  08057C0E  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057C12  0022              MOVS    R2, #0
  08057C14  03A9              ADD     R1, SP, #0x88+var_7C
  08057C16  02A8              ADD     R0, SP, #0x88+var_80
  08057C18  E2F7DCFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057C1C  3120              MOVS    R0, #0x31 ; '1'
  08057C1E  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057C22  6D20              MOVS    R0, #0x6D ; 'm'
  08057C24  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057C28  2F20              MOVS    R0, #0x2F ; '/'
  08057C2A  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057C2E  B1A0              ADR     R0, unk_8057EF4  ; XREF OUT: 0x08057EF4:unk_8057EF4
  08057C30  0490              STR     R0, [SP,#0x88+var_78]
  08057C32  0320              MOVS    R0, #3
  08057C34  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057C38  0022              MOVS    R2, #0
  08057C3A  03A9              ADD     R1, SP, #0x88+var_7C
  08057C3C  02A8              ADD     R0, SP, #0x88+var_80
  08057C3E  E2F7C9FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057C42  6120              MOVS    R0, #0x61 ; 'a'
  08057C44  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057C48  6D20              MOVS    R0, #0x6D ; 'm'
  08057C4A  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057C4E  2F20              MOVS    R0, #0x2F ; '/'
  08057C50  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057C54  A8A0              ADR     R0, unk_8057EF8  ; XREF OUT: 0x08057EF8:unk_8057EF8
  08057C56  0490              STR     R0, [SP,#0x88+var_78]
  08057C58  0320              MOVS    R0, #3
  08057C5A  1FE0              B       loc_8057C9C  ; XREF OUT: 0x08057C9C:loc_8057C9C
loc_8057C5C:
  ; XREF IN: 0x08057B08(Code_Near_Jump)
  08057C5C  0120              MOVS    R0, #1
  08057C5E  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057C62  3920              MOVS    R0, #0x39 ; '9'
  08057C64  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057C68  2F20              MOVS    R0, #0x2F ; '/'
  08057C6A  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057C6E  A3A0              ADR     R0, unk_8057EFC  ; XREF OUT: 0x08057EFC:unk_8057EFC
  08057C70  0490              STR     R0, [SP,#0x88+var_78]
  08057C72  0320              MOVS    R0, #3
  08057C74  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057C78  0022              MOVS    R2, #0
  08057C7A  03A9              ADD     R1, SP, #0x88+var_7C
  08057C7C  02A8              ADD     R0, SP, #0x88+var_80
  08057C7E  E2F7A9FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057C82  3120              MOVS    R0, #0x31 ; '1'
  08057C84  8DF80800          STRB.W  R0, [SP,#0x88+var_80]
  08057C88  3920              MOVS    R0, #0x39 ; '9'
  08057C8A  8DF80900          STRB.W  R0, [SP,#0x88+var_7F]
  08057C8E  2F20              MOVS    R0, #0x2F ; '/'
  08057C90  8DF80A00          STRB.W  R0, [SP,#0x88+var_7E]
  08057C94  0FF28020          ADR.W   R0, unk_8057F18  ; XREF OUT: 0x08057F18:unk_8057F18
  08057C98  0490              STR     R0, [SP,#0x88+var_78]
  08057C9A  0420              MOVS    R0, #4
loc_8057C9C:
  ; XREF IN: 0x08057C5A(Code_Near_Jump)
  08057C9C  8DF81400          STRB.W  R0, [SP,#0x88+var_74]
  08057CA0  0022              MOVS    R2, #0
  08057CA2  03A9              ADD     R1, SP, #0x88+var_7C
  08057CA4  02A8              ADD     R0, SP, #0x88+var_80
  08057CA6  E2F795FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057CAA  9020              MOVS    R0, #0x90
  08057CAC  8DF80400          STRB.W  R0, [SP,#0x88+var_84]
  08057CB0  3120              MOVS    R0, #0x31 ; '1'
  08057CB2  8DF80500          STRB.W  R0, [SP,#0x88+var_84+1]
  08057CB6  0620              MOVS    R0, #6
  08057CB8  8DF80600          STRB.W  R0, [SP,#0x88+var_84+2]
  08057CBC  4F20              MOVS    R0, #0x4F ; 'O'
  08057CBE  8DF80700          STRB.W  R0, [SP,#0x88+var_84+3]
  08057CC2  0020              MOVS    R0, #0
  08057CC4  0090              STR     R0, [SP,#0x88+var_88]
  08057CC6  0123              MOVS    R3, #1
  08057CC8  E87E              LDRB    R0, [R5,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08057CCA  421C              ADDS    R2, R0, #1
  08057CCC  92B2              UXTH    R2, R2
  08057CCE  0221              MOVS    R1, #2
  08057CD0  01A8              ADD     R0, SP, #0x88+var_84
  08057CD2  E2F7D7FD          BL      sub_803A884  ; XREF OUT: 0x0803A884:sub_803A884
  08057CD6  9520              MOVS    R0, #0x95
  08057CD8  8DF80000          STRB.W  R0, [SP,#0x88+var_88]
  08057CDC  3120              MOVS    R0, #0x31 ; '1'
  08057CDE  8DF80100          STRB.W  R0, [SP,#0x88+var_88+1]
  08057CE2  3320              MOVS    R0, #0x33 ; '3'
  08057CE4  8DF80200          STRB.W  R0, [SP,#0x88+var_88+2]
  08057CE8  4F20              MOVS    R0, #0x4F ; 'O'
  08057CEA  8DF80300          STRB.W  R0, [SP,#0x88+var_88+3]
  08057CEE  2621              MOVS    R1, #0x26 ; '&'
  08057CF0  00A8              ADD     R0, SP, #0x88+var_88
  08057CF2  E2F7CBFB          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08057CF6  0CA8              ADD     R0, SP, #0x88+var_58
  08057CF8  0FF22421          ADR.W   R1, unk_8057F20  ; XREF OUT: 0x08057F20:unk_8057F20
  08057CFC  4CC9              LDM     R1!, {R2,R3,R6}  ; XREF OUT: 0x08057F20:unk_8057F20
  08057CFE  4CC0              STM     R0!, {R2,R3,R6}
  08057D00  0FF22821          ADR.W   R1, unk_8057F2C  ; XREF OUT: 0x08057F2C:unk_8057F2C
  08057D04  2422              MOVS    R2, #0x24 ; '$'
  08057D06  D8F7CFFC          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  08057D0A  09A8              ADD     R0, SP, #0x88+var_64
  08057D0C  0FF24021          ADR.W   R1, unk_8057F50  ; XREF OUT: 0x08057F50:unk_8057F50
  08057D10  4CC9              LDM     R1!, {R2,R3,R6}  ; XREF OUT: 0x08057F50:unk_8057F50
  08057D12  4CC0              STM     R0!, {R2,R3,R6}
  08057D14  08A8              ADD     R0, SP, #0x88+var_68
  08057D16  0FF24421          ADR.W   R1, sub_8057F5C  ; XREF OUT: 0x08057F5C:sub_8057F5C
  08057D1A  0A68              LDR     R2, [R1]
  08057D1C  0260              STR     R2, [R0]
  08057D1E  07A8              ADD     R0, SP, #0x88+var_6C
  08057D20  0FF23C21          ADR.W   R1, sub_8057F60  ; XREF OUT: 0x08057F60:sub_8057F60
  08057D24  0A68              LDR     R2, [R1]
  08057D26  0260              STR     R2, [R0]
  08057D28  06A8              ADD     R0, SP, #0x88+var_70
  08057D2A  0FF23821          ADR.W   R1, sub_8057F64  ; XREF OUT: 0x08057F64:sub_8057F64
  08057D2E  0A68              LDR     R2, [R1]
  08057D30  0260              STR     R2, [R0]
  08057D32  0026              MOVS    R6, #0
  08057D34  06AF              ADD     R7, SP, #0x88+var_70
  08057D36  0DF11C08          ADD.W   R8, SP, #0x88+var_6C
  08057D3A  0DF12009          ADD.W   R9, SP, #0x88+var_68
  08057D3E  0DF1240A          ADD.W   R10, SP, #0x88+var_64
  08057D42  0DF13C0B          ADD.W   R11, SP, #0x88+var_4C
loc_8057D46:
  ; XREF IN: 0x08057D90(Code_Near_Jump)
  08057D46  3878              LDRB    R0, [R7]
  08057D48  94F89710          LDRB.W  R1, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057D4C  8842              CMP     R0, R1
  08057D4E  0CBF              ITE EQ
  08057D50  2921              MOVEQ   R1, #0x29 ; ')'
  08057D52  2A21              MOVNE   R1, #0x2A ; '*'
  08057D54  DBF80400          LDR.W   R0, [R11,#4]
  08057D58  0028              CMP     R0, #0
  08057D5A  14BF              ITE NE
  08057D5C  5A46              MOVNE   R2, R11
  08057D5E  0022              MOVEQ   R2, #0
  08057D60  DAF80000          LDR.W   R0, [R10]
  08057D64  0028              CMP     R0, #0
  08057D66  14BF              ITE NE
  08057D68  5346              MOVNE   R3, R10
  08057D6A  0023              MOVEQ   R3, #0
  08057D6C  18F8010B          LDRB.W  R0, [R8],#1
  08057D70  0190              STR     R0, [SP,#0x88+var_84]
  08057D72  19F8010B          LDRB.W  R0, [R9],#1
  08057D76  0090              STR     R0, [SP,#0x88+var_88]
  08057D78  0CA8              ADD     R0, SP, #0x88+var_58
  08057D7A  00EB8600          ADD.W   R0, R0, R6,LSL#2
  08057D7E  E2F78CFE          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08057D82  761C              ADDS    R6, R6, #1
  08057D84  0BF20C0B          ADDW    R11, R11, #0xC
  08057D88  0AF1040A          ADD.W   R10, R10, #4
  08057D8C  7F1C              ADDS    R7, R7, #1
  08057D8E  032E              CMP     R6, #3
  08057D90  D9DB              BLT     loc_8057D46  ; XREF OUT: 0x08057D46:loc_8057D46
  08057D92  E87E              LDRB    R0, [R5,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08057D94  0028              CMP     R0, #0
  08057D96  40F08380          BNE.W   loc_8057EA0  ; XREF OUT: 0x08057EA0:loc_8057EA0
  08057D9A  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057D9E  3328              CMP     R0, #0x33 ; '3'
  08057DA0  1CBF              ITT NE
  08057DA2  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057DA4  0028              CMPNE   R0, #0
  08057DA6  06D1              BNE     loc_8057DB6  ; XREF OUT: 0x08057DB6:loc_8057DB6
  08057DA8  0120              MOVS    R0, #1
  08057DAA  0090              STR     R0, [SP,#0x88+var_88]
  08057DAC  1923              MOVS    R3, #0x19
  08057DAE  2F22              MOVS    R2, #0x2F ; '/'
  08057DB0  3221              MOVS    R1, #0x32 ; '2'
  08057DB2  D7F719FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057DB6:
  ; XREF IN: 0x08057DA6(Code_Near_Jump)
  08057DB6  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057DBA  3428              CMP     R0, #0x34 ; '4'
  08057DBC  1CBF              ITT NE
  08057DBE  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057DC0  0128              CMPNE   R0, #1
  08057DC2  07D1              BNE     loc_8057DD4  ; XREF OUT: 0x08057DD4:loc_8057DD4
  08057DC4  0120              MOVS    R0, #1
  08057DC6  0090              STR     R0, [SP,#0x88+var_88]
  08057DC8  1923              MOVS    R3, #0x19
  08057DCA  2F22              MOVS    R2, #0x2F ; '/'
  08057DCC  3221              MOVS    R1, #0x32 ; '2'
  08057DCE  3120              MOVS    R0, #0x31 ; '1'
  08057DD0  D7F70AFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057DD4:
  ; XREF IN: 0x08057DC2(Code_Near_Jump)
  08057DD4  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057DD8  3528              CMP     R0, #0x35 ; '5'
  08057DDA  1CBF              ITT NE
  08057DDC  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057DDE  0228              CMPNE   R0, #2
  08057DE0  07D1              BNE     loc_8057DF2  ; XREF OUT: 0x08057DF2:loc_8057DF2
  08057DE2  0120              MOVS    R0, #1
  08057DE4  0090              STR     R0, [SP,#0x88+var_88]
  08057DE6  1923              MOVS    R3, #0x19
  08057DE8  2F22              MOVS    R2, #0x2F ; '/'
  08057DEA  3221              MOVS    R1, #0x32 ; '2'
  08057DEC  6120              MOVS    R0, #0x61 ; 'a'
  08057DEE  D7F7FBFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057DF2:
  ; XREF IN: 0x08057DE0(Code_Near_Jump)
  08057DF2  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057DF6  3628              CMP     R0, #0x36 ; '6'
  08057DF8  1CBF              ITT NE
  08057DFA  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057DFC  0328              CMPNE   R0, #3
  08057DFE  06D1              BNE     loc_8057E0E  ; XREF OUT: 0x08057E0E:loc_8057E0E
  08057E00  0120              MOVS    R0, #1
  08057E02  0090              STR     R0, [SP,#0x88+var_88]
  08057E04  1923              MOVS    R3, #0x19
  08057E06  2F22              MOVS    R2, #0x2F ; '/'
  08057E08  4C21              MOVS    R1, #0x4C ; 'L'
  08057E0A  D7F7EDFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057E0E:
  ; XREF IN: 0x08057DFE(Code_Near_Jump)
  08057E0E  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057E12  3728              CMP     R0, #0x37 ; '7'
  08057E14  1CBF              ITT NE
  08057E16  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057E18  0428              CMPNE   R0, #4
  08057E1A  07D1              BNE     loc_8057E2C  ; XREF OUT: 0x08057E2C:loc_8057E2C
  08057E1C  0120              MOVS    R0, #1
  08057E1E  0090              STR     R0, [SP,#0x88+var_88]
  08057E20  1923              MOVS    R3, #0x19
  08057E22  2F22              MOVS    R2, #0x2F ; '/'
  08057E24  4C21              MOVS    R1, #0x4C ; 'L'
  08057E26  3120              MOVS    R0, #0x31 ; '1'
  08057E28  D7F7DEFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057E2C:
  ; XREF IN: 0x08057E1A(Code_Near_Jump)
  08057E2C  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057E30  3828              CMP     R0, #0x38 ; '8'
  08057E32  1CBF              ITT NE
  08057E34  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057E36  0528              CMPNE   R0, #5
  08057E38  07D1              BNE     loc_8057E4A  ; XREF OUT: 0x08057E4A:loc_8057E4A
  08057E3A  0120              MOVS    R0, #1
  08057E3C  0090              STR     R0, [SP,#0x88+var_88]
  08057E3E  1923              MOVS    R3, #0x19
  08057E40  2F22              MOVS    R2, #0x2F ; '/'
  08057E42  4C21              MOVS    R1, #0x4C ; 'L'
  08057E44  6120              MOVS    R0, #0x61 ; 'a'
  08057E46  D7F7CFFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057E4A:
  ; XREF IN: 0x08057E38(Code_Near_Jump)
  08057E4A  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057E4E  3928              CMP     R0, #0x39 ; '9'
  08057E50  1CBF              ITT NE
  08057E52  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057E54  0628              CMPNE   R0, #6
  08057E56  06D1              BNE     loc_8057E66  ; XREF OUT: 0x08057E66:loc_8057E66
  08057E58  0120              MOVS    R0, #1
  08057E5A  0090              STR     R0, [SP,#0x88+var_88]
  08057E5C  1923              MOVS    R3, #0x19
  08057E5E  2F22              MOVS    R2, #0x2F ; '/'
  08057E60  6621              MOVS    R1, #0x66 ; 'f'
  08057E62  D7F7C1FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057E66:
  ; XREF IN: 0x08057E56(Code_Near_Jump)
  08057E66  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057E6A  3A28              CMP     R0, #0x3A ; ':'
  08057E6C  1CBF              ITT NE
  08057E6E  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057E70  0728              CMPNE   R0, #7
  08057E72  07D1              BNE     loc_8057E84  ; XREF OUT: 0x08057E84:loc_8057E84
  08057E74  0120              MOVS    R0, #1
  08057E76  0090              STR     R0, [SP,#0x88+var_88]
  08057E78  1923              MOVS    R3, #0x19
  08057E7A  2F22              MOVS    R2, #0x2F ; '/'
  08057E7C  6621              MOVS    R1, #0x66 ; 'f'
  08057E7E  3120              MOVS    R0, #0x31 ; '1'
  08057E80  D7F7B2FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057E84:
  ; XREF IN: 0x08057E72(Code_Near_Jump)
  08057E84  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057E88  3B28              CMP     R0, #0x3B ; ';'
  08057E8A  1CBF              ITT NE
  08057E8C  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057E8E  0828              CMPNE   R0, #8
  08057E90  25D1              BNE     loc_8057EDE  ; XREF OUT: 0x08057EDE:loc_8057EDE
  08057E92  0120              MOVS    R0, #1
  08057E94  0090              STR     R0, [SP,#0x88+var_88]
  08057E96  1923              MOVS    R3, #0x19
  08057E98  2F22              MOVS    R2, #0x2F ; '/'
  08057E9A  6621              MOVS    R1, #0x66 ; 'f'
  08057E9C  6120              MOVS    R0, #0x61 ; 'a'
  08057E9E  1CE0              B       loc_8057EDA  ; XREF OUT: 0x08057EDA:loc_8057EDA
loc_8057EA0:
  ; XREF IN: 0x08057D96(Code_Near_Jump)
  08057EA0  0128              CMP     R0, #1
  08057EA2  1CD1              BNE     loc_8057EDE  ; XREF OUT: 0x08057EDE:loc_8057EDE
  08057EA4  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057EA8  3C28              CMP     R0, #0x3C ; '<'
  08057EAA  1CBF              ITT NE
  08057EAC  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057EAE  0928              CMPNE   R0, #9
  08057EB0  06D1              BNE     loc_8057EC0  ; XREF OUT: 0x08057EC0:loc_8057EC0
  08057EB2  0120              MOVS    R0, #1
  08057EB4  0090              STR     R0, [SP,#0x88+var_88]
  08057EB6  1923              MOVS    R3, #0x19
  08057EB8  2F22              MOVS    R2, #0x2F ; '/'
  08057EBA  3221              MOVS    R1, #0x32 ; '2'
  08057EBC  D7F794FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057EC0:
  ; XREF IN: 0x08057EB0(Code_Near_Jump)
  08057EC0  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08057EC4  3D28              CMP     R0, #0x3D ; '='
  08057EC6  1CBF              ITT NE
  08057EC8  287F              LDRBNE  R0, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08057ECA  0A28              CMPNE   R0, #0xA
  08057ECC  07D1              BNE     loc_8057EDE  ; XREF OUT: 0x08057EDE:loc_8057EDE
  08057ECE  0120              MOVS    R0, #1
  08057ED0  0090              STR     R0, [SP,#0x88+var_88]
  08057ED2  1923              MOVS    R3, #0x19
  08057ED4  2F22              MOVS    R2, #0x2F ; '/'
  08057ED6  3221              MOVS    R1, #0x32 ; '2'
  08057ED8  3120              MOVS    R0, #0x31 ; '1'
loc_8057EDA:
  ; XREF IN: 0x08057E9E(Code_Near_Jump)
  08057EDA  D7F785FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8057EDE:
  ; XREF IN: 0x08057E90(Code_Near_Jump), 0x08057EA2(Code_Near_Jump), 0x08057ECC(Code_Near_Jump)
  08057EDE  19B0              ADD     SP, SP, #0x64 ; 'd'
  08057EE0  BDE8F08F          POP.W   {R4-R11,PC}
