; ============================================================================
; Function: sub_802EEAC
; Address:  0x0802EEAC - 0x0802EEEC (size=64 bytes, chunks=1)
; Callers (105):
;   <- 0x0802F01C (sub_802F002) [Code_Near_Call]
;   <- 0x0802F02A (sub_802F002) [Code_Near_Call]
;   <- 0x0802F05E (sub_802F002) [Code_Near_Call]
;   <- 0x0802F06E (sub_802F002) [Code_Near_Call]
;   <- 0x08031D3C (sub_8031CEE) [Code_Near_Call]
;   <- 0x080343C4 (sub_80343B4) [Code_Near_Call]
;   <- 0x080343CE (sub_80343B4) [Code_Near_Call]
;   <- 0x080343D8 (sub_80343B4) [Code_Near_Call]
;   <- 0x080343E2 (sub_80343B4) [Code_Near_Call]
;   <- 0x080343EC (sub_80343B4) [Code_Near_Call]
;   <- 0x08034904 (sub_80348F4) [Code_Near_Call]
;   <- 0x0803490E (sub_80348F4) [Code_Near_Call]
;   <- 0x08034918 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034922 (sub_80348F4) [Code_Near_Call]
;   <- 0x0803492C (sub_80348F4) [Code_Near_Call]
;   <- 0x08035292 (sub_803520E) [Code_Near_Call]
;   <- 0x080353EE (sub_803520E) [Code_Near_Call]
;   <- 0x0803575E (sub_803520E) [Code_Near_Call]
;   <- 0x080361EC (sub_8036142) [Code_Near_Call]
;   <- 0x080361F6 (sub_8036142) [Code_Near_Call]
;   <- 0x08036200 (sub_8036142) [Code_Near_Call]
;   <- 0x0803620A (sub_8036142) [Code_Near_Call]
;   <- 0x08036214 (sub_8036142) [Code_Near_Call]
;   <- 0x080365D2 (sub_8036142) [Code_Near_Call]
;   <- 0x08036C38 (sub_8036142) [Code_Near_Call]
;   <- 0x08036C4A (sub_8036142) [Code_Near_Call]
;   <- 0x08037D3A (sub_8036142) [Code_Near_Call]
;   <- 0x08037FB0 (sub_8036142) [Code_Near_Call]
;   <- 0x08037FC4 (sub_8036142) [Code_Near_Call]
;   <- 0x08038402 (sub_8036142) [Code_Near_Call]
;   <- 0x08038B90 (sub_8036142) [Code_Near_Call]
;   <- 0x08038BA4 (sub_8036142) [Code_Near_Call]
;   <- 0x08039164 (sub_8036142) [Code_Near_Call]
;   <- 0x08039214 (sub_8036142) [Code_Near_Call]
;   <- 0x08039228 (sub_8036142) [Code_Near_Call]
;   <- 0x0803956A (sub_8036142) [Code_Near_Call]
;   <- 0x0803957E (sub_8036142) [Code_Near_Call]
;   <- 0x08039608 (sub_8036142) [Code_Near_Call]
;   <- 0x0803961C (sub_8036142) [Code_Near_Call]
;   <- 0x08039AD2 (sub_8036142) [Code_Near_Call]
;   <- 0x08039ADC (sub_8036142) [Code_Near_Call]
;   <- 0x08039AE6 (sub_8036142) [Code_Near_Call]
;   <- 0x08039AF0 (sub_8036142) [Code_Near_Call]
;   <- 0x08039AFA (sub_8036142) [Code_Near_Call]
;   <- 0x08039F3E (sub_8039EB0) [Code_Near_Call]
;   <- 0x0803A510 (sub_803A48C) [Code_Near_Call]
;   <- 0x0803A52A (sub_803A48C) [Code_Near_Call]
;   <- 0x0803A90C (sub_803A8E2) [Code_Near_Call]
;   <- 0x0803A926 (sub_803A8E2) [Code_Near_Call]
;   <- 0x0803A9A4 (sub_803A99A) [Code_Near_Call]
;   ... (55 more callers)
; ============================================================================

sub_802EEAC:
  ; XREF IN: 0x0802F01C(Code_Near_Call), 0x0802F02A(Code_Near_Call), 0x0802F05E(Code_Near_Call), 0x0802F06E(Code_Near_Call), 0x08031D3C(Code_Near_Call), 0x080343C4(Code_Near_Call), 0x080343CE(Code_Near_Call), 0x080343D8(Code_Near_Call), ... (+97)
  0802EEAC  C828              CMP     R0, #0xC8
  0802EEAE  00D3              BCC     loc_802EEB2  ; XREF OUT: 0x0802EEB2:loc_802EEB2
  0802EEB0  7047              BX      LR
loc_802EEB2:
  ; XREF IN: 0x0802EEAE(Code_Near_Jump)
  0802EEB2  30B4              PUSH    {R4,R5}
  0802EEB4  8318              ADDS    R3, R0, R2
  0802EEB6  9BB2              UXTH    R3, R3
  0802EEB8  C82B              CMP     R3, #0xC8
  0802EEBA  28BF              IT CS
  0802EEBC  C0F1C802          RSBCS.W R2, R0, #0xC8
  0802EEC0  0123              MOVS    R3, #1
  0802EEC2  01F00704          AND.W   R4, R1, #7
  0802EEC6  A340              LSLS    R3, R4
  0802EEC8  DBB2              UXTB    R3, R3
  0802EECA  C908              LSRS    R1, R1, #3
  0802EECC  C824              MOVS    R4, #0xC8
  0802EECE  DFF8C85D          LDR.W   R5, =unk_20000008  ; XREF OUT: 0x0802FC98:off_802FC98, 0x20000008:unk_20000008
  0802EED2  04FB0151          MLA.W   R1, R4, R1, R5
  0802EED6  4018              ADDS    R0, R0, R1
  0802EED8  D2B2              UXTB    R2, R2
  0802EEDA  2AB1              CBZ     R2, loc_802EEE8  ; XREF OUT: 0x0802EEE8:loc_802EEE8
loc_802EEDC:
  ; XREF IN: 0x0802EEE6(Code_Near_Jump)
  0802EEDC  0178              LDRB    R1, [R0]
  0802EEDE  1943              ORRS    R1, R3
  0802EEE0  00F8011B          STRB.W  R1, [R0],#1
  0802EEE4  521E              SUBS    R2, R2, #1
  0802EEE6  F9D1              BNE     loc_802EEDC  ; XREF OUT: 0x0802EEDC:loc_802EEDC
loc_802EEE8:
  ; XREF IN: 0x0802EEDA(Code_Near_Jump)
  0802EEE8  30BC              POP     {R4,R5}
  0802EEEA  7047              BX      LR
