; ============================================================================
; Function: sub_80306FE
; Address:  0x080306FE - 0x0803071C (size=30 bytes, chunks=1)
; Callers (6):
;   <- 0x0802EDCE (sub_802ED60) [Code_Near_Call]
;   <- 0x08034B9E (sub_80348F4) [Code_Near_Call]
;   <- 0x08034BB2 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034BD4 (sub_80348F4) [Code_Near_Call]
;   <- 0x08037E52 (sub_8036142) [Code_Near_Call]
;   <- 0x0803820C (sub_8036142) [Code_Near_Call]
; ============================================================================

sub_80306FE:
  ; XREF IN: 0x0802EDCE(Code_Near_Call), 0x08034B9E(Code_Near_Call), 0x08034BB2(Code_Near_Call), 0x08034BD4(Code_Near_Call), 0x08037E52(Code_Near_Call), 0x0803820C(Code_Near_Call)
  080306FE  0246              MOV     R2, R0
  08030700  1378              LDRB    R3, [R2]
  08030702  1BB1              CBZ     R3, loc_803070C  ; XREF OUT: 0x0803070C:loc_803070C
loc_8030704:
  ; XREF IN: 0x0803070A(Code_Near_Jump)
  08030704  12F8013F          LDRB.W  R3, [R2,#1]!
  08030708  002B              CMP     R3, #0
  0803070A  FBD1              BNE     loc_8030704  ; XREF OUT: 0x08030704:loc_8030704
loc_803070C:
  ; XREF IN: 0x08030702(Code_Near_Jump), 0x08030718(Code_Near_Jump)
  0803070C  11F8013B          LDRB.W  R3, [R1],#1
  08030710  1370              STRB    R3, [R2]
  08030712  12F8013B          LDRB.W  R3, [R2],#1
  08030716  002B              CMP     R3, #0
  08030718  F8D1              BNE     loc_803070C  ; XREF OUT: 0x0803070C:loc_803070C
  0803071A  7047              BX      LR
