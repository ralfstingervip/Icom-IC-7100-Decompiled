; ============================================================================
; Function: sub_803A9DA
; Address:  0x0803A9DA - 0x0803AA9A (size=192 bytes, chunks=1)
; Callers (1):
;   <- 0x0803A5D0 (sub_803A48C) [Code_Near_Jump]
; Callees (3):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0803A9C8 (sub_803A99A) [Code_Near_Jump]
; ============================================================================

sub_803A9DA:
  ; XREF IN: 0x0803A5D0(Code_Near_Jump)
  0803A9DA  10B5              PUSH    {R4,LR}
  0803A9DC  0446              MOV     R4, R0
  0803A9DE  A078              LDRB    R0, [R4,#2]
  0803A9E0  A0F10802          SUB.W   R2, R0, #8
  0803A9E4  D2B2              UXTB    R2, R2
  0803A9E6  6178              LDRB    R1, [R4,#1]
  0803A9E8  2078              LDRB    R0, [R4]
  0803A9EA  001D              ADDS    R0, R0, #4
  0803A9EC  C0B2              UXTB    R0, R0
  0803A9EE  F4F75DFA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A9F2  A078              LDRB    R0, [R4,#2]
  0803A9F4  A0F10802          SUB.W   R2, R0, #8
  0803A9F8  D2B2              UXTB    R2, R2
  0803A9FA  6078              LDRB    R0, [R4,#1]
  0803A9FC  411C              ADDS    R1, R0, #1
  0803A9FE  C9B2              UXTB    R1, R1
  0803AA00  2078              LDRB    R0, [R4]
  0803AA02  001D              ADDS    R0, R0, #4
  0803AA04  C0B2              UXTB    R0, R0
  0803AA06  F4F751FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803AA0A  E078              LDRB    R0, [R4,#3]
  0803AA0C  A0F10802          SUB.W   R2, R0, #8
  0803AA10  D2B2              UXTB    R2, R2
  0803AA12  6078              LDRB    R0, [R4,#1]
  0803AA14  011D              ADDS    R1, R0, #4
  0803AA16  C9B2              UXTB    R1, R1
  0803AA18  2078              LDRB    R0, [R4]
  0803AA1A  F4F76EFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803AA1E  E078              LDRB    R0, [R4,#3]
  0803AA20  A0F10802          SUB.W   R2, R0, #8
  0803AA24  D2B2              UXTB    R2, R2
  0803AA26  6078              LDRB    R0, [R4,#1]
  0803AA28  011D              ADDS    R1, R0, #4
  0803AA2A  C9B2              UXTB    R1, R1
  0803AA2C  2078              LDRB    R0, [R4]
  0803AA2E  401C              ADDS    R0, R0, #1
  0803AA30  C0B2              UXTB    R0, R0
  0803AA32  F4F762FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803AA36  A078              LDRB    R0, [R4,#2]
  0803AA38  A0F10802          SUB.W   R2, R0, #8
  0803AA3C  D2B2              UXTB    R2, R2
  0803AA3E  6078              LDRB    R0, [R4,#1]
  0803AA40  E178              LDRB    R1, [R4,#3]
  0803AA42  0818              ADDS    R0, R1, R0
  0803AA44  811E              SUBS    R1, R0, #2
  0803AA46  C9B2              UXTB    R1, R1
  0803AA48  2078              LDRB    R0, [R4]
  0803AA4A  001D              ADDS    R0, R0, #4
  0803AA4C  C0B2              UXTB    R0, R0
  0803AA4E  F4F72DFA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803AA52  A078              LDRB    R0, [R4,#2]
  0803AA54  A0F10802          SUB.W   R2, R0, #8
  0803AA58  D2B2              UXTB    R2, R2
  0803AA5A  6078              LDRB    R0, [R4,#1]
  0803AA5C  E178              LDRB    R1, [R4,#3]
  0803AA5E  0818              ADDS    R0, R1, R0
  0803AA60  411E              SUBS    R1, R0, #1
  0803AA62  C9B2              UXTB    R1, R1
  0803AA64  2078              LDRB    R0, [R4]
  0803AA66  001D              ADDS    R0, R0, #4
  0803AA68  C0B2              UXTB    R0, R0
  0803AA6A  F4F71FFA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803AA6E  E078              LDRB    R0, [R4,#3]
  0803AA70  A0F10802          SUB.W   R2, R0, #8
  0803AA74  D2B2              UXTB    R2, R2
  0803AA76  6078              LDRB    R0, [R4,#1]
  0803AA78  011D              ADDS    R1, R0, #4
  0803AA7A  C9B2              UXTB    R1, R1
  0803AA7C  2078              LDRB    R0, [R4]
  0803AA7E  A378              LDRB    R3, [R4,#2]
  0803AA80  1818              ADDS    R0, R3, R0
  0803AA82  801E              SUBS    R0, R0, #2
  0803AA84  C0B2              UXTB    R0, R0
  0803AA86  F4F738FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803AA8A  E078              LDRB    R0, [R4,#3]
  0803AA8C  A0F10802          SUB.W   R2, R0, #8
  0803AA90  D2B2              UXTB    R2, R2
  0803AA92  6078              LDRB    R0, [R4,#1]
  0803AA94  011D              ADDS    R1, R0, #4
  0803AA96  C9B2              UXTB    R1, R1
  0803AA98  96E7              B       loc_803A9C8  ; XREF OUT: 0x0803A9C8:loc_803A9C8
