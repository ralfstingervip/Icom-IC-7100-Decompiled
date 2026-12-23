; ============================================================================
; Function: sub_803AB20
; Address:  0x0803AB20 - 0x0803ABC8 (size=168 bytes, chunks=1)
; Callers (1):
;   <- 0x0803AC58 (sub_803ABC8) [Code_Near_Jump]
; Callees (3):
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Jump]
; ============================================================================

sub_803AB20:
  ; XREF IN: 0x0803AC58(Code_Near_Jump)
  0803AB20  10B5              PUSH    {R4,LR}
  0803AB22  0446              MOV     R4, R0
  0803AB24  E078              LDRB    R0, [R4,#3]
  0803AB26  A0F10A02          SUB.W   R2, R0, #0xA
  0803AB2A  D2B2              UXTB    R2, R2
  0803AB2C  6078              LDRB    R0, [R4,#1]
  0803AB2E  411D              ADDS    R1, R0, #5
  0803AB30  C9B2              UXTB    R1, R1
  0803AB32  2078              LDRB    R0, [R4]
  0803AB34  401C              ADDS    R0, R0, #1
  0803AB36  C0B2              UXTB    R0, R0
  0803AB38  F4F7DFFA          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803AB3C  A078              LDRB    R0, [R4,#2]
  0803AB3E  A0F10A02          SUB.W   R2, R0, #0xA
  0803AB42  D2B2              UXTB    R2, R2
  0803AB44  6078              LDRB    R0, [R4,#1]
  0803AB46  411C              ADDS    R1, R0, #1
  0803AB48  C9B2              UXTB    R1, R1
  0803AB4A  2078              LDRB    R0, [R4]
  0803AB4C  401D              ADDS    R0, R0, #5
  0803AB4E  C0B2              UXTB    R0, R0
  0803AB50  F4F7ACF9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803AB54  E078              LDRB    R0, [R4,#3]
  0803AB56  A0F10A02          SUB.W   R2, R0, #0xA
  0803AB5A  D2B2              UXTB    R2, R2
  0803AB5C  6078              LDRB    R0, [R4,#1]
  0803AB5E  411D              ADDS    R1, R0, #5
  0803AB60  C9B2              UXTB    R1, R1
  0803AB62  2078              LDRB    R0, [R4]
  0803AB64  A378              LDRB    R3, [R4,#2]
  0803AB66  1818              ADDS    R0, R3, R0
  0803AB68  C01E              SUBS    R0, R0, #3
  0803AB6A  C0B2              UXTB    R0, R0
  0803AB6C  F4F7C5FA          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803AB70  E078              LDRB    R0, [R4,#3]
  0803AB72  A0F10A02          SUB.W   R2, R0, #0xA
  0803AB76  D2B2              UXTB    R2, R2
  0803AB78  6078              LDRB    R0, [R4,#1]
  0803AB7A  411D              ADDS    R1, R0, #5
  0803AB7C  C9B2              UXTB    R1, R1
  0803AB7E  2078              LDRB    R0, [R4]
  0803AB80  A378              LDRB    R3, [R4,#2]
  0803AB82  1818              ADDS    R0, R3, R0
  0803AB84  801E              SUBS    R0, R0, #2
  0803AB86  C0B2              UXTB    R0, R0
  0803AB88  F4F7B7FA          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803AB8C  A078              LDRB    R0, [R4,#2]
  0803AB8E  A0F10A02          SUB.W   R2, R0, #0xA
  0803AB92  D2B2              UXTB    R2, R2
  0803AB94  6078              LDRB    R0, [R4,#1]
  0803AB96  E178              LDRB    R1, [R4,#3]
  0803AB98  0818              ADDS    R0, R1, R0
  0803AB9A  C11E              SUBS    R1, R0, #3
  0803AB9C  C9B2              UXTB    R1, R1
  0803AB9E  2078              LDRB    R0, [R4]
  0803ABA0  401D              ADDS    R0, R0, #5
  0803ABA2  C0B2              UXTB    R0, R0
  0803ABA4  F4F782F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803ABA8  A078              LDRB    R0, [R4,#2]
  0803ABAA  A0F10A02          SUB.W   R2, R0, #0xA
  0803ABAE  D2B2              UXTB    R2, R2
  0803ABB0  6078              LDRB    R0, [R4,#1]
  0803ABB2  E178              LDRB    R1, [R4,#3]
  0803ABB4  0818              ADDS    R0, R1, R0
  0803ABB6  811E              SUBS    R1, R0, #2
  0803ABB8  C9B2              UXTB    R1, R1
  0803ABBA  2078              LDRB    R0, [R4]
  0803ABBC  401D              ADDS    R0, R0, #5
  0803ABBE  C0B2              UXTB    R0, R0
  0803ABC0  BDE81040          POP.W   {R4,LR}
  0803ABC4  F4F772B9          B.W     sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
