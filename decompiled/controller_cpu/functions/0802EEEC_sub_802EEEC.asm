; ============================================================================
; Function: sub_802EEEC
; Address:  0x0802EEEC - 0x0802EF50 (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0x0803E2B4 (sub_803E128) [Code_Near_Call]
; ============================================================================

sub_802EEEC:
  ; XREF IN: 0x0803E2B4(Code_Near_Call)
  0802EEEC  F0B4              PUSH    {R4-R7}
  0802EEEE  049C              LDR     R4, [SP,#0x10+arg_0]
  0802EEF0  63B3              CBZ     R3, loc_802EF4C  ; XREF OUT: 0x0802EF4C:loc_802EF4C
  0802EEF2  C828              CMP     R0, #0xC8
  0802EEF4  2AD2              BCS     loc_802EF4C  ; XREF OUT: 0x0802EF4C:loc_802EF4C
  0802EEF6  8518              ADDS    R5, R0, R2
  0802EEF8  ADB2              UXTH    R5, R5
  0802EEFA  C82D              CMP     R5, #0xC8
  0802EEFC  28BF              IT CS
  0802EEFE  C0F1C802          RSBCS.W R2, R0, #0xC8
  0802EF02  0125              MOVS    R5, #1
  0802EF04  01F00706          AND.W   R6, R1, #7
  0802EF08  B540              LSLS    R5, R6
  0802EF0A  EDB2              UXTB    R5, R5
  0802EF0C  C908              LSRS    R1, R1, #3
  0802EF0E  C826              MOVS    R6, #0xC8
  0802EF10  DFF8847D          LDR.W   R7, =unk_20000008  ; XREF OUT: 0x0802FC98:off_802FC98, 0x20000008:unk_20000008
  0802EF14  06FB0171          MLA.W   R1, R6, R1, R7
  0802EF18  4018              ADDS    R0, R0, R1
  0802EF1A  0021              MOVS    R1, #0
  0802EF1C  0027              MOVS    R7, #0
  0802EF1E  07E0              B       loc_802EF30  ; XREF OUT: 0x0802EF30:loc_802EF30
loc_802EF20:
  ; XREF IN: 0x0802EF4A(Code_Near_Jump)
  0802EF20  2018              ADDS    R0, R4, R0
  0802EF22  0027              MOVS    R7, #0
  0802EF24  04E0              B       loc_802EF30  ; XREF OUT: 0x0802EF30:loc_802EF30
loc_802EF26:
  ; XREF IN: 0x0802EF40(Code_Near_Jump)
  0802EF26  0678              LDRB    R6, [R0]
  0802EF28  2E43              ORRS    R6, R5
  0802EF2A  00F8016B          STRB.W  R6, [R0],#1
  0802EF2E  7F1C              ADDS    R7, R7, #1
loc_802EF30:
  ; XREF IN: 0x0802EF1E(Code_Near_Jump), 0x0802EF24(Code_Near_Jump)
  0802EF30  FFB2              UXTB    R7, R7
  0802EF32  9F42              CMP     R7, R3
  0802EF34  05D2              BCS     loc_802EF42  ; XREF OUT: 0x0802EF42:loc_802EF42
  0802EF36  4E1C              ADDS    R6, R1, #1
  0802EF38  C9B2              UXTB    R1, R1
  0802EF3A  D2B2              UXTB    R2, R2
  0802EF3C  9142              CMP     R1, R2
  0802EF3E  3146              MOV     R1, R6
  0802EF40  F1D3              BCC     loc_802EF26  ; XREF OUT: 0x0802EF26:loc_802EF26
loc_802EF42:
  ; XREF IN: 0x0802EF34(Code_Near_Jump)
  0802EF42  6118              ADDS    R1, R4, R1
  0802EF44  C9B2              UXTB    R1, R1
  0802EF46  D2B2              UXTB    R2, R2
  0802EF48  9142              CMP     R1, R2
  0802EF4A  E9D3              BCC     loc_802EF20  ; XREF OUT: 0x0802EF20:loc_802EF20
loc_802EF4C:
  ; XREF IN: 0x0802EEF0(Code_Near_Jump), 0x0802EEF4(Code_Near_Jump)
  0802EF4C  F0BC              POP     {R4-R7}
  0802EF4E  7047              BX      LR
