; ============================================================================
; Function: sub_803F45C
; Address:  0x0803F45C - 0x0803F890 (size=1076 bytes, chunks=1)
; Callers (2):
;   <- 0x0803A6EC (sub_803A65E) [Code_Near_Jump]
;   <- 0x0804011A (sub_80400F0) [Code_Near_Call]
; Callees (5):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802E7BC (sub_802E7BC) [Code_Near_Call]
; Strings referenced (1):
;   0x0804051C: 'DST:'
; ============================================================================

sub_803F45C:
  ; XREF IN: 0x0804011A(Code_Near_Call)
  0803F45C  2DE9F041          PUSH.W  {R4-R8,LR}
  0803F460  86B0              SUB     SP, SP, #0x18
  0803F462  0446              MOV     R4, R0
  0803F464  8846              MOV     R8, R1
  0803F466  1646              MOV     R6, R2
  0803F468  1F46              MOV     R7, R3
  0803F46A  0C9D              LDR     R5, [SP,#0x30+arg_0]
  0803F46C  002D              CMP     R5, #0
  0803F46E  00F00C82          BEQ.W   loc_803F88A  ; XREF OUT: 0x0803F88A:loc_803F88A
  0803F472  5A20              MOVS    R0, #0x5A ; 'Z'
  0803F474  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F478  1420              MOVS    R0, #0x14
  0803F47A  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F47E  3C20              MOVS    R0, #0x3C ; '<'
  0803F480  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F484  0C20              MOVS    R0, #0xC
  0803F486  8DF80B00          STRB.W  R0, [SP,#0x30+var_25]
  0803F48A  0220              MOVS    R0, #2
  0803F48C  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F490  0020              MOVS    R0, #0
  0803F492  8DF81600          STRB.W  R0, [SP,#0x30+var_1A]
  0803F496  0720              MOVS    R0, #7
  0803F498  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F49C  0A21              MOVS    R1, #0xA
  0803F49E  A81D              ADDS    R0, R5, #6
  0803F4A0  F0F742FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F4A4  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F4A8  05F20600          ADDW    R0, R5, #6
  0803F4AC  0490              STR     R0, [SP,#0x30+var_20]
  0803F4AE  0022              MOVS    R2, #0
  0803F4B0  03A9              ADD     R1, SP, #0x30+var_24
  0803F4B2  02A8              ADD     R0, SP, #0x30+var_28
  0803F4B4  FBF78EF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F4B8  5420              MOVS    R0, #0x54 ; 'T'
  0803F4BA  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F4BE  2220              MOVS    R0, #0x22 ; '"'
  0803F4C0  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F4C4  4220              MOVS    R0, #0x42 ; 'B'
  0803F4C6  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F4CA  0220              MOVS    R0, #2
  0803F4CC  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F4D0  0720              MOVS    R0, #7
  0803F4D2  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F4D6  0B21              MOVS    R1, #0xB
  0803F4D8  05F11000          ADD.W   R0, R5, #0x10
  0803F4DC  F0F724FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F4E0  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F4E4  05F11000          ADD.W   R0, R5, #0x10
  0803F4E8  0490              STR     R0, [SP,#0x30+var_20]
  0803F4EA  0022              MOVS    R2, #0
  0803F4EC  03A9              ADD     R1, SP, #0x30+var_24
  0803F4EE  02A8              ADD     R0, SP, #0x30+var_28
  0803F4F0  FBF770F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F4F4  5A20              MOVS    R0, #0x5A ; 'Z'
  0803F4F6  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F4FA  3020              MOVS    R0, #0x30 ; '0'
  0803F4FC  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F500  1220              MOVS    R0, #0x12
  0803F502  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F506  0220              MOVS    R0, #2
  0803F508  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F50C  0720              MOVS    R0, #7
  0803F50E  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F512  0320              MOVS    R0, #3
  0803F514  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F518  56A0              ADR     R0, loc_803F674  ; XREF OUT: 0x0803F674:loc_803F674
  0803F51A  0490              STR     R0, [SP,#0x30+var_20]
  0803F51C  0022              MOVS    R2, #0
  0803F51E  03A9              ADD     R1, SP, #0x30+var_24
  0803F520  02A8              ADD     R0, SP, #0x30+var_28
  0803F522  FBF757F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F526  7020              MOVS    R0, #0x70 ; 'p'
  0803F528  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F52C  3020              MOVS    R0, #0x30 ; '0'
  0803F52E  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F532  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F536  0020              MOVS    R0, #0
  0803F538  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F53C  0720              MOVS    R0, #7
  0803F53E  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F542  0621              MOVS    R1, #6
  0803F544  05F11B00          ADD.W   R0, R5, #0x1B
  0803F548  F0F7EEFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F54C  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F550  05F21B00          ADDW    R0, R5, #0x1B
  0803F554  0490              STR     R0, [SP,#0x30+var_20]
  0803F556  0022              MOVS    R2, #0
  0803F558  03A9              ADD     R1, SP, #0x30+var_24
  0803F55A  02A8              ADD     R0, SP, #0x30+var_28
  0803F55C  FBF73AF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F560  4E20              MOVS    R0, #0x4E ; 'N'
  0803F562  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F566  3D20              MOVS    R0, #0x3D ; '='
  0803F568  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F56C  1E20              MOVS    R0, #0x1E
  0803F56E  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F572  0220              MOVS    R0, #2
  0803F574  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F578  0720              MOVS    R0, #7
  0803F57A  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F57E  032C              CMP     R4, #3
  0803F580  02BF              ITTT EQ
  0803F582  0420              MOVEQ   R0, #4
  0803F584  8DF81400          STRBEQ.W R0, [SP,#0x30+var_1C]
  0803F588  DFF8CC07          LDREQ.W R0, =aDst_0; "DST:"  ; XREF OUT: 0x0803FD58:off_803FD58, 0x0804051C:aDst_0
  0803F58C  04D0              BEQ     loc_803F598  ; XREF OUT: 0x0803F598:loc_803F598
  0803F58E  0520              MOVS    R0, #5
  0803F590  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F594  DFF8C407          LDR.W   R0, =unk_8040524  ; XREF OUT: 0x0803FD5C:off_803FD5C, 0x08040524:unk_8040524
loc_803F598:
  ; XREF IN: 0x0803F58C(Code_Near_Jump)
  0803F598  0490              STR     R0, [SP,#0x30+var_20]
  0803F59A  0022              MOVS    R2, #0
  0803F59C  03A9              ADD     R1, SP, #0x30+var_24
  0803F59E  02A8              ADD     R0, SP, #0x30+var_28
  0803F5A0  FBF718F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F5A4  7020              MOVS    R0, #0x70 ; 'p'
  0803F5A6  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F5AA  3D20              MOVS    R0, #0x3D ; '='
  0803F5AC  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F5B0  3020              MOVS    R0, #0x30 ; '0'
  0803F5B2  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F5B6  0020              MOVS    R0, #0
  0803F5B8  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F5BC  0720              MOVS    R0, #7
  0803F5BE  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F5C2  0721              MOVS    R1, #7
  0803F5C4  05F12600          ADD.W   R0, R5, #0x26 ; '&'
  0803F5C8  F0F7AEFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F5CC  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F5D0  05F22600          ADDW    R0, R5, #0x26 ; '&'
  0803F5D4  0490              STR     R0, [SP,#0x30+var_20]
  0803F5D6  0022              MOVS    R2, #0
  0803F5D8  03A9              ADD     R1, SP, #0x30+var_24
  0803F5DA  02A8              ADD     R0, SP, #0x30+var_28
  0803F5DC  FAF7FAFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F5E0  95F82400          LDRB.W  R0, [R5,#0x24]
  0803F5E4  E8B1              CBZ     R0, loc_803F622  ; XREF OUT: 0x0803F622:loc_803F622
  0803F5E6  0420              MOVS    R0, #4
  0803F5E8  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F5EC  7120              MOVS    R0, #0x71 ; 'q'
  0803F5EE  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F5F2  1D20              MOVS    R0, #0x1D
  0803F5F4  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F5F8  0020              MOVS    R0, #0
  0803F5FA  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F5FE  0320              MOVS    R0, #3
  0803F600  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F604  0321              MOVS    R1, #3
  0803F606  05F12100          ADD.W   R0, R5, #0x21 ; '!'
  0803F60A  F0F78DFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F60E  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F612  05F22100          ADDW    R0, R5, #0x21 ; '!'
  0803F616  0490              STR     R0, [SP,#0x30+var_20]
  0803F618  0022              MOVS    R2, #0
  0803F61A  03A9              ADD     R1, SP, #0x30+var_24
  0803F61C  02A8              ADD     R0, SP, #0x30+var_28
  0803F61E  FAF7D9FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803F622:
  ; XREF IN: 0x0803F5E4(Code_Near_Jump)
  0803F622  05F12400          ADD.W   R0, R5, #0x24 ; '$'
  0803F626  407A              LDRB    R0, [R0,#9]
  0803F628  30BB              CBNZ    R0, loc_803F678  ; XREF OUT: 0x0803F678:loc_803F678
  0803F62A  95F82400          LDRB.W  R0, [R5,#0x24]
  0803F62E  0028              CMP     R0, #0
  0803F630  14BF              ITE NE
  0803F632  2620              MOVNE   R0, #0x26 ; '&'
  0803F634  0420              MOVEQ   R0, #4
  0803F636  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F63A  7120              MOVS    R0, #0x71 ; 'q'
  0803F63C  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F640  7820              MOVS    R0, #0x78 ; 'x'
  0803F642  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F646  0020              MOVS    R0, #0
  0803F648  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F64C  0720              MOVS    R0, #7
  0803F64E  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F652  B8F1030F          CMP.W   R8, #3
  0803F656  04BF              ITT EQ
  0803F658  0320              MOVEQ   R0, #3
  0803F65A  8DF80C00          STRBEQ.W R0, [SP,#0x30+var_24]
  0803F65E  1321              MOVS    R1, #0x13
  0803F660  05F13700          ADD.W   R0, R5, #0x37 ; '7'
  0803F664  F0F760FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F668  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F66C  05F23700          ADDW    R0, R5, #0x37 ; '7'
  0803F670  BFE0              B       loc_803F7F2  ; XREF OUT: 0x0803F7F2:loc_803F7F2
loc_803F674:
  ; XREF IN: 0x0803F518(Data_Offset)
  0803F674  474C              LDR     R4, loc_803F794  ; XREF OUT: 0x0803F794:loc_803F794
  0803F676  3A00              MOVS    R2, R7
loc_803F678:
  ; XREF IN: 0x0803F628(Code_Near_Jump)
  0803F678  0128              CMP     R0, #1
  0803F67A  1DD1              BNE     loc_803F6B8  ; XREF OUT: 0x0803F6B8:loc_803F6B8
  0803F67C  95F82400          LDRB.W  R0, [R5,#0x24]
  0803F680  0028              CMP     R0, #0
  0803F682  14BF              ITE NE
  0803F684  2620              MOVNE   R0, #0x26 ; '&'
  0803F686  0420              MOVEQ   R0, #4
  0803F688  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F68C  7120              MOVS    R0, #0x71 ; 'q'
  0803F68E  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F692  7820              MOVS    R0, #0x78 ; 'x'
  0803F694  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F698  0020              MOVS    R0, #0
  0803F69A  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F69E  0720              MOVS    R0, #7
  0803F6A0  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F6A4  1321              MOVS    R1, #0x13
  0803F6A6  05F13700          ADD.W   R0, R5, #0x37 ; '7'
  0803F6AA  F0F73DFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F6AE  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F6B2  05F23700          ADDW    R0, R5, #0x37 ; '7'
  0803F6B6  9CE0              B       loc_803F7F2  ; XREF OUT: 0x0803F7F2:loc_803F7F2
loc_803F6B8:
  ; XREF IN: 0x0803F67A(Code_Near_Jump)
  0803F6B8  0228              CMP     R0, #2
  0803F6BA  52D1              BNE     loc_803F762  ; XREF OUT: 0x0803F762:loc_803F762
  0803F6BC  95F82400          LDRB.W  R0, [R5,#0x24]
  0803F6C0  0028              CMP     R0, #0
  0803F6C2  14BF              ITE NE
  0803F6C4  2620              MOVNE   R0, #0x26 ; '&'
  0803F6C6  0420              MOVEQ   R0, #4
  0803F6C8  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F6CC  7120              MOVS    R0, #0x71 ; 'q'
  0803F6CE  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F6D2  7820              MOVS    R0, #0x78 ; 'x'
  0803F6D4  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F6D8  0020              MOVS    R0, #0
  0803F6DA  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F6DE  0720              MOVS    R0, #7
  0803F6E0  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F6E4  032C              CMP     R4, #3
  0803F6E6  04BF              ITT EQ
  0803F6E8  0320              MOVEQ   R0, #3
  0803F6EA  8DF80C00          STRBEQ.W R0, [SP,#0x30+var_24]
  0803F6EE  1321              MOVS    R1, #0x13
  0803F6F0  05F13700          ADD.W   R0, R5, #0x37 ; '7'
  0803F6F4  F0F718FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F6F8  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F6FC  05F23700          ADDW    R0, R5, #0x37 ; '7'
  0803F700  0490              STR     R0, [SP,#0x30+var_20]
  0803F702  0197              STR     R7, [SP,#0x30+var_2C]
  0803F704  0096              STR     R6, [SP,#0x30+var_30]
  0803F706  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803F70A  03AA              ADD     R2, SP, #0x30+var_24
  0803F70C  0021              MOVS    R1, #0
  0803F70E  0020              MOVS    R0, #0
  0803F710  FEF7F0FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803F714  3878              LDRB    R0, [R7]
  0803F716  0090              STR     R0, [SP,#0x30+var_30]
  0803F718  3378              LDRB    R3, [R6]
  0803F71A  0022              MOVS    R2, #0
  0803F71C  03A9              ADD     R1, SP, #0x30+var_24
  0803F71E  02A8              ADD     R0, SP, #0x30+var_28
  0803F720  FAF79DFF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803F724  5F20              MOVS    R0, #0x5F ; '_'
  0803F726  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F72A  7120              MOVS    R0, #0x71 ; 'q'
  0803F72C  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F730  3620              MOVS    R0, #0x36 ; '6'
  0803F732  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F736  0720              MOVS    R0, #7
  0803F738  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F73C  0020              MOVS    R0, #0
  0803F73E  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F742  0921              MOVS    R1, #9
  0803F744  05F12E00          ADD.W   R0, R5, #0x2E ; '.'
  0803F748  F0F7EEFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F74C  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F750  05F22E00          ADDW    R0, R5, #0x2E ; '.'
  0803F754  0490              STR     R0, [SP,#0x30+var_20]
  0803F756  0022              MOVS    R2, #0
  0803F758  03A9              ADD     R1, SP, #0x30+var_24
  0803F75A  02A8              ADD     R0, SP, #0x30+var_28
  0803F75C  FAF73AFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F760  59E0              B       loc_803F816  ; XREF OUT: 0x0803F816:loc_803F816
loc_803F762:
  ; XREF IN: 0x0803F6BA(Code_Near_Jump)
  0803F762  0328              CMP     R0, #3
  0803F764  57D1              BNE     loc_803F816  ; XREF OUT: 0x0803F816:loc_803F816
  0803F766  95F82400          LDRB.W  R0, [R5,#0x24]
  0803F76A  0028              CMP     R0, #0
  0803F76C  14BF              ITE NE
  0803F76E  2620              MOVNE   R0, #0x26 ; '&'
  0803F770  0420              MOVEQ   R0, #4
  0803F772  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F776  7120              MOVS    R0, #0x71 ; 'q'
  0803F778  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F77C  0C20              MOVS    R0, #0xC
  0803F77E  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F782  0020              MOVS    R0, #0
  0803F784  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F788  0720              MOVS    R0, #7
  0803F78A  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F78E  0221              MOVS    R1, #2
  0803F790  05F13700          ADD.W   R0, R5, #0x37 ; '7'
loc_803F794:
  ; XREF IN: 0x0803F674(Data_Read)
  0803F794  F0F7C8FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F798  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F79C  05F23700          ADDW    R0, R5, #0x37 ; '7'
  0803F7A0  0490              STR     R0, [SP,#0x30+var_20]
  0803F7A2  0022              MOVS    R2, #0
  0803F7A4  03A9              ADD     R1, SP, #0x30+var_24
  0803F7A6  02A8              ADD     R0, SP, #0x30+var_28
  0803F7A8  FAF714FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F7AC  95F82400          LDRB.W  R0, [R5,#0x24]
  0803F7B0  0028              CMP     R0, #0
  0803F7B2  14BF              ITE NE
  0803F7B4  3420              MOVNE   R0, #0x34 ; '4'
  0803F7B6  1220              MOVEQ   R0, #0x12
  0803F7B8  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803F7BC  7120              MOVS    R0, #0x71 ; 'q'
  0803F7BE  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803F7C2  6C20              MOVS    R0, #0x6C ; 'l'
  0803F7C4  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803F7C8  0020              MOVS    R0, #0
  0803F7CA  8DF81500          STRB.W  R0, [SP,#0x30+var_1B]
  0803F7CE  0720              MOVS    R0, #7
  0803F7D0  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803F7D4  B8F1030F          CMP.W   R8, #3
  0803F7D8  04BF              ITT EQ
  0803F7DA  0320              MOVEQ   R0, #3
  0803F7DC  8DF80C00          STRBEQ.W R0, [SP,#0x30+var_24]
  0803F7E0  1021              MOVS    R1, #0x10
  0803F7E2  05F13900          ADD.W   R0, R5, #0x39 ; '9'
  0803F7E6  F0F79FFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F7EA  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803F7EE  05F23900          ADDW    R0, R5, #0x39 ; '9'
loc_803F7F2:
  ; XREF IN: 0x0803F670(Code_Near_Jump), 0x0803F6B6(Code_Near_Jump)
  0803F7F2  0490              STR     R0, [SP,#0x30+var_20]
  0803F7F4  0197              STR     R7, [SP,#0x30+var_2C]
  0803F7F6  0096              STR     R6, [SP,#0x30+var_30]
  0803F7F8  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803F7FC  03AA              ADD     R2, SP, #0x30+var_24
  0803F7FE  0021              MOVS    R1, #0
  0803F800  0020              MOVS    R0, #0
  0803F802  FEF777FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803F806  3878              LDRB    R0, [R7]
  0803F808  0090              STR     R0, [SP,#0x30+var_30]
  0803F80A  3378              LDRB    R3, [R6]
  0803F80C  0022              MOVS    R2, #0
  0803F80E  03A9              ADD     R1, SP, #0x30+var_24
  0803F810  02A8              ADD     R0, SP, #0x30+var_28
  0803F812  FAF724FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803F816:
  ; XREF IN: 0x0803F760(Code_Near_Jump), 0x0803F764(Code_Near_Jump)
  0803F816  2879              LDRB    R0, [R5,#4]
  0803F818  0106              LSLS    R1, R0, #0x18
  0803F81A  36D5              BPL     loc_803F88A  ; XREF OUT: 0x0803F88A:loc_803F88A
  0803F81C  4106              LSLS    R1, R0, #0x19
  0803F81E  24D5              BPL     loc_803F86A  ; XREF OUT: 0x0803F86A:loc_803F86A
  0803F820  C0F30111          UBFX.W  R1, R0, #4, #2
  0803F824  09B3              CBZ     R1, loc_803F86A  ; XREF OUT: 0x0803F86A:loc_803F86A
  0803F826  0129              CMP     R1, #1
  0803F828  0ED1              BNE     loc_803F848  ; XREF OUT: 0x0803F848:loc_803F848
  0803F82A  291D              ADDS    R1, R5, #4
  0803F82C  4978              LDRB    R1, [R1,#1]
  0803F82E  0022              MOVS    R2, #0
  0803F830  0192              STR     R2, [SP,#0x30+var_2C]
  0803F832  C0F38010          UBFX.W  R0, R0, #6, #1
  0803F836  0090              STR     R0, [SP,#0x30+var_30]
  0803F838  01F00F00          AND.W   R0, R1, #0xF
  0803F83C  431C              ADDS    R3, R0, #1
  0803F83E  DBB2              UXTB    R3, R3
  0803F840  0809              LSRS    R0, R1, #4
  0803F842  421C              ADDS    R2, R0, #1
  0803F844  D2B2              UXTB    R2, R2
  0803F846  1CE0              B       loc_803F882  ; XREF OUT: 0x0803F882:loc_803F882
loc_803F848:
  ; XREF IN: 0x0803F828(Code_Near_Jump)
  0803F848  0229              CMP     R1, #2
  0803F84A  1ED1              BNE     loc_803F88A  ; XREF OUT: 0x0803F88A:loc_803F88A
  0803F84C  291D              ADDS    R1, R5, #4
  0803F84E  4978              LDRB    R1, [R1,#1]
  0803F850  0122              MOVS    R2, #1
  0803F852  0192              STR     R2, [SP,#0x30+var_2C]
  0803F854  C0F38010          UBFX.W  R0, R0, #6, #1
  0803F858  0090              STR     R0, [SP,#0x30+var_30]
  0803F85A  01F00F00          AND.W   R0, R1, #0xF
  0803F85E  431C              ADDS    R3, R0, #1
  0803F860  DBB2              UXTB    R3, R3
  0803F862  0809              LSRS    R0, R1, #4
  0803F864  421C              ADDS    R2, R0, #1
  0803F866  D2B2              UXTB    R2, R2
  0803F868  0BE0              B       loc_803F882  ; XREF OUT: 0x0803F882:loc_803F882
loc_803F86A:
  ; XREF IN: 0x0803F81E(Code_Near_Jump), 0x0803F824(Code_Near_Jump)
  0803F86A  0021              MOVS    R1, #0
  0803F86C  0191              STR     R1, [SP,#0x30+var_2C]
  0803F86E  C0F38010          UBFX.W  R0, R0, #6, #1
  0803F872  0090              STR     R0, [SP,#0x30+var_30]
  0803F874  281D              ADDS    R0, R5, #4
  0803F876  4078              LDRB    R0, [R0,#1]
  0803F878  00F00F00          AND.W   R0, R0, #0xF
  0803F87C  431C              ADDS    R3, R0, #1
  0803F87E  DBB2              UXTB    R3, R3
  0803F880  0022              MOVS    R2, #0
loc_803F882:
  ; XREF IN: 0x0803F846(Code_Near_Jump), 0x0803F868(Code_Near_Jump)
  0803F882  1221              MOVS    R1, #0x12
  0803F884  0A20              MOVS    R0, #0xA
  0803F886  EEF799FF          BL      sub_802E7BC  ; XREF OUT: 0x0802E7BC:sub_802E7BC
loc_803F88A:
  ; XREF IN: 0x0803A6EC(Code_Near_Jump), 0x0803F46E(Code_Near_Jump), 0x0803F81A(Code_Near_Jump), 0x0803F84A(Code_Near_Jump)
  0803F88A  06B0              ADD     SP, SP, #0x18
  0803F88C  BDE8F081          POP.W   {R4-R8,PC}
