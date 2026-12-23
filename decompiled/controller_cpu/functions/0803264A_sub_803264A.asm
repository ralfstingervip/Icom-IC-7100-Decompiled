; ============================================================================
; Function: sub_803264A
; Address:  0x0803264A - 0x08032692 (size=72 bytes, chunks=1)
; Callers (3):
;   <- 0x08030ECE (sub_8030E6A) [Code_Near_Call]
;   <- 0x0806532C (sub_8065312) [Code_Near_Call]
;   <- 0x08066B6C (sub_8066AB6) [Code_Near_Call]
; Callees (4):
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
;   -> 0x08032692 (sub_8032692) [Code_Near_Call]
;   -> 0x080326C6 (sub_80326C6) [Code_Near_Jump]
;   -> 0x080326E8 (sub_80326E8) [Code_Near_Jump]
; ============================================================================

sub_803264A:
  ; XREF IN: 0x08030ECE(Code_Near_Call), 0x0806532C(Code_Near_Call), 0x08066B6C(Code_Near_Call)
  0803264A  10B5              PUSH    {R4,LR}
  0803264C  82B0              SUB     SP, SP, #8
  0803264E  9848              LDR     R0, =GPIOA_CRL  ; XREF OUT: 0x080328B0:off_80328B0, 0x40010800:GPIOA_CRL
  08032650  CFF7F5FB          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  08032654  ADF80000          STRH.W  R0, [SP,#0x10+var_10]
  08032658  9DF80100          LDRB.W  R0, [SP,#0x10+var_10+1]
  0803265C  00F00801          AND.W   R1, R0, #8
  08032660  944A              LDR     R2, =byte_20001E24  ; XREF OUT: 0x080328B4:off_80328B4, 0x20001E24:byte_20001E24
  08032662  537C              LDRB    R3, [R2,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  08032664  03F00804          AND.W   R4, R3, #8
  08032668  A142              CMP     R1, R4
  0803266A  0CD1              BNE     loc_8032686  ; XREF OUT: 0x08032686:loc_8032686
  0803266C  C043              MVNS    R0, R0
  0803266E  0006              LSLS    R0, R0, #0x18
  08032670  C00E              LSRS    R0, R0, #0x1B
  08032672  60F3C303          BFI.W   R3, R0, #3, #1
  08032676  5374              STRB    R3, [R2,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  08032678  11B9              CBNZ    R1, loc_8032680  ; XREF OUT: 0x08032680:loc_8032680
  0803267A  00F00AF8          BL      sub_8032692  ; XREF OUT: 0x08032692:sub_8032692
  0803267E  05E0              B       loc_803268C  ; XREF OUT: 0x0803268C:loc_803268C
loc_8032680:
  ; XREF IN: 0x08032678(Code_Near_Jump)
  08032680  BDE81340          POP.W   {R0,R1,R4,LR}
  08032684  1FE0              B       sub_80326C6  ; XREF OUT: 0x080326C6:sub_80326C6
loc_8032686:
  ; XREF IN: 0x0803266A(Code_Near_Jump)
  08032686  01B9              CBNZ    R1, locret_803268A  ; XREF OUT: 0x0803268A:locret_803268A
  08032688  00E0              B       loc_803268C  ; XREF OUT: 0x0803268C:loc_803268C
locret_803268A:
  ; XREF IN: 0x08032686(Code_Near_Jump)
  0803268A  13BD              POP     {R0,R1,R4,PC}
loc_803268C:
  ; XREF IN: 0x0803267E(Code_Near_Jump), 0x08032688(Code_Near_Jump)
  0803268C  BDE81340          POP.W   {R0,R1,R4,LR}
  08032690  2AE0              B       sub_80326E8  ; XREF OUT: 0x080326E8:sub_80326E8
