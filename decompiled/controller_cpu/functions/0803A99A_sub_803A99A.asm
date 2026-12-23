; ============================================================================
; Function: sub_803A99A
; Address:  0x0803A99A - 0x0803A9DA (size=64 bytes, chunks=1)
; Callers (5):
;   <- 0x0803A56C (sub_803A48C) [Code_Near_Jump]
;   <- 0x0803A804 (sub_803A7F6) [Code_Near_Call]
;   <- 0x0803A8A0 (sub_803A884) [Code_Near_Call]
;   <- 0x0803AA98 (sub_803A9DA) [Code_Near_Jump]
;   <- 0x0803E35A (sub_803E2BE) [Code_Near_Jump]
; Callees (3):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Jump]
; ============================================================================

sub_803A99A:
  ; XREF IN: 0x0803A56C(Code_Near_Jump), 0x0803A804(Code_Near_Call), 0x0803A8A0(Code_Near_Call)
  0803A99A  10B5              PUSH    {R4,LR}
  0803A99C  0446              MOV     R4, R0
  0803A99E  A278              LDRB    R2, [R4,#2]
  0803A9A0  6178              LDRB    R1, [R4,#1]
  0803A9A2  2078              LDRB    R0, [R4]
  0803A9A4  F4F782FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A9A8  E278              LDRB    R2, [R4,#3]
  0803A9AA  6178              LDRB    R1, [R4,#1]
  0803A9AC  2078              LDRB    R0, [R4]
  0803A9AE  F4F7A4FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803A9B2  A278              LDRB    R2, [R4,#2]
  0803A9B4  6078              LDRB    R0, [R4,#1]
  0803A9B6  E178              LDRB    R1, [R4,#3]
  0803A9B8  0818              ADDS    R0, R1, R0
  0803A9BA  411E              SUBS    R1, R0, #1
  0803A9BC  C9B2              UXTB    R1, R1
  0803A9BE  2078              LDRB    R0, [R4]
loc_803A9C0:
  ; XREF IN: 0x0803E35A(Code_Near_Jump)
  0803A9C0  F4F774FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A9C4  E278              LDRB    R2, [R4,#3]
  0803A9C6  6178              LDRB    R1, [R4,#1]
loc_803A9C8:
  ; XREF IN: 0x0803AA98(Code_Near_Jump)
  0803A9C8  2078              LDRB    R0, [R4]
  0803A9CA  A378              LDRB    R3, [R4,#2]
  0803A9CC  1818              ADDS    R0, R3, R0
  0803A9CE  401E              SUBS    R0, R0, #1
  0803A9D0  C0B2              UXTB    R0, R0
  0803A9D2  BDE81040          POP.W   {R4,LR}
  0803A9D6  F4F790BB          B.W     sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
