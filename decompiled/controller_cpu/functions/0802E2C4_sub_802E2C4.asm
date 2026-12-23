; ============================================================================
; Function: sub_802E2C4
; Address:  0x0802E2C4 - 0x0802E378 (size=180 bytes, chunks=1)
; Callers (2):
;   <- 0x080416AC (sub_8041510) [Code_Near_Call]
;   <- 0x08042EDC (sub_8042D42) [Code_Near_Call]
; Callees (3):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
; Strings referenced (7):
;   0x0802E3B0: '(Sun)'
;   0x0802E3B8: '(Mon)'
;   0x0802E3C0: '(Tue)'
;   0x0802E3C8: '(Wed)'
;   0x0802E3D0: '(Thu)'
;   0x0802E3D8: '(Fri)'
;   0x0802E3E0: '(Sat)'
; ============================================================================

sub_802E2C4:
  ; XREF IN: 0x080416AC(Code_Near_Call), 0x08042EDC(Code_Near_Call)
  0802E2C4  7CB5              PUSH    {R2-R6,LR}
  0802E2C6  0546              MOV     R5, R0
  0802E2C8  0E46              MOV     R6, R1
  0802E2CA  1446              MOV     R4, R2
  0802E2CC  0521              MOVS    R1, #5
  0802E2CE  00A8              ADD     R0, SP, #0x18+var_18
  0802E2D0  02F0BAF9          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0802E2D4  072D              CMP     R5, #7
  0802E2D6  21D1              BNE     loc_802E31C  ; XREF OUT: 0x0802E31C:loc_802E31C
  0802E2D8  0425              MOVS    R5, #4
  0802E2DA  761E              SUBS    R6, R6, #1; switch 7 cases
  0802E2DC  062E              CMP     R6, #6
  0802E2DE  45D8              BHI     def_802E2E0; jumptable 0802E2E0 default case  ; XREF OUT: 0x0802E36C:def_802E2E0
  0802E2E0  DFE806F0          TBB.W   [PC,R6]; switch jump  ; XREF OUT: 0x0802E2EC:loc_802E2EC, 0x0802E2F2:loc_802E2F2, 0x0802E2F8:loc_802E2F8, 0x0802E2FE:loc_802E2FE
jpt_802E2E0:
  0802E2E4  04                DCB 4; jump table for switch statement
  0802E2E5  07                DCB 7
  0802E2E6  0A                DCB 0xA
  0802E2E7  0D                DCB 0xD
  0802E2E8  10                DCB 0x10
  0802E2E9  13                DCB 0x13
  0802E2EA  16                DCB 0x16
  0802E2EB  00                ALIGN 2
loc_802E2EC:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E2EC  0FF28800          ADR.W   R0, dword_802E378; jumptable 0802E2E0 case 1  ; XREF OUT: 0x0802E378:dword_802E378
  0802E2F0  10E0              B       loc_802E314  ; XREF OUT: 0x0802E314:loc_802E314
loc_802E2F2:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E2F2  0FF28C00          ADR.W   R0, dword_802E380; jumptable 0802E2E0 case 2  ; XREF OUT: 0x0802E380:dword_802E380
  0802E2F6  0DE0              B       loc_802E314  ; XREF OUT: 0x0802E314:loc_802E314
loc_802E2F8:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E2F8  0FF28C00          ADR.W   R0, dword_802E388; jumptable 0802E2E0 case 3  ; XREF OUT: 0x0802E388:dword_802E388
  0802E2FC  0AE0              B       loc_802E314  ; XREF OUT: 0x0802E314:loc_802E314
loc_802E2FE:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E2FE  0FF29000          ADR.W   R0, dword_802E390; jumptable 0802E2E0 case 4  ; XREF OUT: 0x0802E390:dword_802E390
  0802E302  07E0              B       loc_802E314  ; XREF OUT: 0x0802E314:loc_802E314
loc_802E304:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E304  0FF29000          ADR.W   R0, dword_802E398; jumptable 0802E2E0 case 5  ; XREF OUT: 0x0802E398:dword_802E398
  0802E308  04E0              B       loc_802E314  ; XREF OUT: 0x0802E314:loc_802E314
loc_802E30A:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E30A  0FF29400          ADR.W   R0, dword_802E3A0; jumptable 0802E2E0 case 6  ; XREF OUT: 0x0802E3A0:dword_802E3A0
  0802E30E  01E0              B       loc_802E314  ; XREF OUT: 0x0802E314:loc_802E314
loc_802E310:
  ; XREF IN: 0x0802E2E0(Code_Near_Jump)
  0802E310  0FF29400          ADR.W   R0, dword_802E3A8; jumptable 0802E2E0 case 7  ; XREF OUT: 0x0802E3A8:dword_802E3A8
loc_802E314:
  ; XREF IN: 0x0802E2F0(Code_Near_Jump), 0x0802E2F6(Code_Near_Jump), 0x0802E2FC(Code_Near_Jump), 0x0802E302(Code_Near_Jump), 0x0802E308(Code_Near_Jump), 0x0802E30E(Code_Near_Jump)
  0802E314  00A9              ADD     R1, SP, #0x18+var_18
  0802E316  0268              LDR     R2, [R0]  ; XREF OUT: 0x0802E378:dword_802E378, 0x0802E380:dword_802E380, 0x0802E388:dword_802E388, 0x0802E390:dword_802E390
  0802E318  0A60              STR     R2, [R1,#0x18+var_18]
  0802E31A  27E0              B       def_802E2E0; jumptable 0802E2E0 default case  ; XREF OUT: 0x0802E36C:def_802E2E0
loc_802E31C:
  ; XREF IN: 0x0802E2D6(Code_Near_Jump)
  0802E31C  0525              MOVS    R5, #5
  0802E31E  761E              SUBS    R6, R6, #1; switch 7 cases
  0802E320  062E              CMP     R6, #6
  0802E322  23D8              BHI     def_802E2E0; jumptable 0802E2E0 default case  ; XREF OUT: 0x0802E36C:def_802E2E0
  0802E324  DFE806F0          TBB.W   [PC,R6]; switch jump  ; XREF OUT: 0x0802E330:loc_802E330, 0x0802E338:loc_802E338, 0x0802E340:loc_802E340, 0x0802E348:loc_802E348
jpt_802E324:
  0802E328  04                DCB 4; jump table for switch statement
  0802E329  08                DCB 8
  0802E32A  0C                DCB 0xC
  0802E32B  10                DCB 0x10
  0802E32C  14                DCB 0x14
  0802E32D  18                DCB 0x18
  0802E32E  1C                DCB 0x1C
  0802E32F  00                ALIGN 2
loc_802E330:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E330  0522              MOVS    R2, #5; jumptable 0802E324 case 1
  0802E332  0FF27C01          ADR.W   R1, aSun; "(Sun)"  ; XREF OUT: 0x0802E3B0:aSun
  0802E336  16E0              B       loc_802E366  ; XREF OUT: 0x0802E366:loc_802E366
loc_802E338:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E338  0522              MOVS    R2, #5; jumptable 0802E324 case 2
  0802E33A  0FF27C01          ADR.W   R1, aMon; "(Mon)"  ; XREF OUT: 0x0802E3B8:aMon
  0802E33E  12E0              B       loc_802E366  ; XREF OUT: 0x0802E366:loc_802E366
loc_802E340:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E340  0522              MOVS    R2, #5; jumptable 0802E324 case 3
  0802E342  0FF27C01          ADR.W   R1, aTue; "(Tue)"  ; XREF OUT: 0x0802E3C0:aTue
  0802E346  0EE0              B       loc_802E366  ; XREF OUT: 0x0802E366:loc_802E366
loc_802E348:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E348  0522              MOVS    R2, #5; jumptable 0802E324 case 4
  0802E34A  0FF27C01          ADR.W   R1, aWed; "(Wed)"  ; XREF OUT: 0x0802E3C8:aWed
  0802E34E  0AE0              B       loc_802E366  ; XREF OUT: 0x0802E366:loc_802E366
loc_802E350:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E350  0522              MOVS    R2, #5; jumptable 0802E324 case 5
  0802E352  0FF27C01          ADR.W   R1, aThu; "(Thu)"  ; XREF OUT: 0x0802E3D0:aThu
  0802E356  06E0              B       loc_802E366  ; XREF OUT: 0x0802E366:loc_802E366
loc_802E358:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E358  0522              MOVS    R2, #5; jumptable 0802E324 case 6
  0802E35A  0FF27C01          ADR.W   R1, aFri; "(Fri)"  ; XREF OUT: 0x0802E3D8:aFri
  0802E35E  02E0              B       loc_802E366  ; XREF OUT: 0x0802E366:loc_802E366
loc_802E360:
  ; XREF IN: 0x0802E324(Code_Near_Jump)
  0802E360  0522              MOVS    R2, #5; jumptable 0802E324 case 7
  0802E362  0FF27C01          ADR.W   R1, aSat; "(Sat)"  ; XREF OUT: 0x0802E3E0:aSat
loc_802E366:
  ; XREF IN: 0x0802E336(Code_Near_Jump), 0x0802E33E(Code_Near_Jump), 0x0802E346(Code_Near_Jump), 0x0802E34E(Code_Near_Jump), 0x0802E356(Code_Near_Jump), 0x0802E35E(Code_Near_Jump)
  0802E366  00A8              ADD     R0, SP, #0x18+var_18
  0802E368  02F09EF9          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
def_802E2E0:
  ; XREF IN: 0x0802E2DE(Code_Near_Jump), 0x0802E31A(Code_Near_Jump), 0x0802E322(Code_Near_Jump)
  0802E36C  2A46              MOV     R2, R5; jumptable 0802E2E0 default case
  0802E36E  00A9              ADD     R1, SP, #0x18+var_18
  0802E370  2046              MOV     R0, R4
  0802E372  02F089F9          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0802E376  73BD              POP     {R0,R1,R4-R6,PC}
