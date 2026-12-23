; ============================================================================
; Function: sub_802EBA0
; Address:  0x0802EBA0 - 0x0802EC0C (size=108 bytes, chunks=1)
; Callers (10):
;   <- 0x08004C2A (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004CFE (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004E16 (sub_8004D84) [Code_Near_Call]
;   <- 0x08004EE8 (sub_8004D84) [Code_Near_Call]
;   <- 0x080051A4 (sub_80050A6) [Code_Near_Call]
;   <- 0x0800533E (sub_80050A6) [Code_Near_Call]
;   <- 0x0802FE24 (sub_802FD98) [Code_Near_Call]
;   <- 0x0802FE34 (sub_802FD98) [Code_Near_Call]
;   <- 0x0802FF0A (sub_802FD98) [Code_Near_Call]
;   <- 0x0802FF1C (sub_802FD98) [Code_Near_Call]
; ============================================================================

sub_802EBA0:
  ; XREF IN: 0x08004C2A(Code_Near_Call), 0x08004CFE(Code_Near_Call), 0x08004E16(Code_Near_Call), 0x08004EE8(Code_Near_Call), 0x080051A4(Code_Near_Call), 0x0800533E(Code_Near_Call), 0x0802FE24(Code_Near_Call), 0x0802FE34(Code_Near_Call), ... (+2)
  0802EBA0  A1F12002          SUB.W   R2, R1, #0x20 ; ' '
  0802EBA4  D2B2              UXTB    R2, R2
  0802EBA6  602A              CMP     R2, #0x60 ; '`'
  0802EBA8  26D3              BCC     loc_802EBF8  ; XREF OUT: 0x0802EBF8:loc_802EBF8
  0802EBAA  A1F10F02          SUB.W   R2, R1, #0xF
  0802EBAE  112A              CMP     R2, #0x11
  0802EBB0  38BF              IT CC
  0802EBB2  01F15102          ADDCC.W R2, R1, #0x51 ; 'Q'
  0802EBB6  1FD3              BCC     loc_802EBF8  ; XREF OUT: 0x0802EBF8:loc_802EBF8
  0802EBB8  59B1              CBZ     R1, loc_802EBD2  ; XREF OUT: 0x0802EBD2:loc_802EBD2
  0802EBBA  0F29              CMP     R1, #0xF
  0802EBBC  38BF              IT CC
  0802EBBE  01F17002          ADDCC.W R2, R1, #0x70 ; 'p'
  0802EBC2  19D3              BCC     loc_802EBF8  ; XREF OUT: 0x0802EBF8:loc_802EBF8
  0802EBC4  F029              CMP     R1, #0xF0
  0802EBC6  04D3              BCC     loc_802EBD2  ; XREF OUT: 0x0802EBD2:loc_802EBD2
  0802EBC8  FF29              CMP     R1, #0xFF
  0802EBCA  18BF              IT NE
  0802EBCC  A1F17102          SUBNE.W R2, R1, #0x71 ; 'q'
  0802EBD0  12D1              BNE     loc_802EBF8  ; XREF OUT: 0x0802EBF8:loc_802EBF8
loc_802EBD2:
  ; XREF IN: 0x0802EBB8(Code_Near_Jump), 0x0802EBC6(Code_Near_Jump)
  0802EBD2  01F16002          ADD.W   R2, R1, #0x60 ; '`'
  0802EBD6  D2B2              UXTB    R2, R2
  0802EBD8  402A              CMP     R2, #0x40 ; '@'
  0802EBDA  0CD2              BCS     loc_802EBF6  ; XREF OUT: 0x0802EBF6:loc_802EBF6
  0802EBDC  DFF87427          LDR.W   R2, =unk_20001044  ; XREF OUT: 0x0802F354:off_802F354, 0x20001044:unk_20001044
  0802EBE0  527A              LDRB    R2, [R2,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0802EBE2  1206              LSLS    R2, R2, #0x18
  0802EBE4  58BF              IT PL
  0802EBE6  3F22              MOVPL   R2, #0x3F ; '?'
  0802EBE8  0ED5              BPL     loc_802EC08  ; XREF OUT: 0x0802EC08:loc_802EC08
  0802EBEA  0328              CMP     R0, #3
  0802EBEC  0CBF              ITE EQ
  0802EBEE  FF22              MOVEQ   R2, #0xFF
  0802EBF0  A1F11202          SUBNE.W R2, R1, #0x12
  0802EBF4  05E0              B       loc_802EC02  ; XREF OUT: 0x0802EC02:loc_802EC02
loc_802EBF6:
  ; XREF IN: 0x0802EBDA(Code_Near_Jump)
  0802EBF6  FF22              MOVS    R2, #0xFF
loc_802EBF8:
  ; XREF IN: 0x0802EBA8(Code_Near_Jump), 0x0802EBB6(Code_Near_Jump), 0x0802EBC2(Code_Near_Jump), 0x0802EBD0(Code_Near_Jump)
  0802EBF8  DFF85807          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0802F354:off_802F354, 0x20001044:unk_20001044
  0802EBFC  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0802EBFE  0006              LSLS    R0, R0, #0x18
  0802EC00  02D5              BPL     loc_802EC08  ; XREF OUT: 0x0802EC08:loc_802EC08
loc_802EC02:
  ; XREF IN: 0x0802EBF4(Code_Near_Jump)
  0802EC02  5C29              CMP     R1, #0x5C ; '\'
  0802EC04  08BF              IT EQ
  0802EC06  8E22              MOVEQ   R2, #0x8E
loc_802EC08:
  ; XREF IN: 0x0802EBE8(Code_Near_Jump), 0x0802EC00(Code_Near_Jump)
  0802EC08  D0B2              UXTB    R0, R2
  0802EC0A  7047              BX      LR
