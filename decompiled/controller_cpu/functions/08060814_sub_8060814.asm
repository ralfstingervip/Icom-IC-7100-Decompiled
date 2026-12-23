; ============================================================================
; Function: sub_8060814
; Address:  0x08060814 - 0x080608E0 (size=204 bytes, chunks=1)
; Callers (1):
;   <- 0x080601D2 (sub_8060180) [Code_Near_Jump]
; Callees (18):
;   -> 0x08060956 (sub_8060956) [Code_Near_Jump]
;   -> 0x08060992 (sub_8060992) [Code_Near_Jump]
;   -> 0x080608E0 (sub_80608E0) [Code_Near_Jump]
;   -> 0x08060932 (sub_8060932) [Code_Near_Jump]
;   -> 0x080609F6 (sub_80609F6) [Code_Near_Jump]
;   -> 0x080609C6 (sub_80609C6) [Code_Near_Jump]
;   -> 0x08060A1A (sub_8060A1A) [Code_Near_Jump]
;   -> 0x08060A3E (sub_8060A3E) [Code_Near_Jump]
;   -> 0x08060A62 (sub_8060A62) [Code_Near_Jump]
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x08060A86 (sub_8060A86) [Code_Near_Jump]
;   -> 0x08060AF2 (sub_8060AF2) [Code_Near_Jump]
;   -> 0x08060AAA (sub_8060AAA) [Code_Near_Jump]
;   -> 0x08060B16 (sub_8060B16) [Code_Near_Jump]
;   -> 0x08060B3A (sub_8060B3A) [Code_Near_Jump]
;   -> 0x08060B74 (sub_8060B74) [Code_Near_Jump]
;   -> 0x08060C04 (sub_8060C04) [Code_Near_Jump]
;   -> 0x08060C28 (sub_8060C28) [Code_Near_Jump]
; ============================================================================

sub_8060814:
  ; XREF IN: 0x080601D2(Code_Near_Jump)
  08060814  10B5              PUSH    {R4,LR}
  08060816  1C46              MOV     R4, R3
  08060818  5378              LDRB    R3, [R2,#1]
  0806081A  2370              STRB    R3, [R4]
  0806081C  132B              CMP     R3, #0x13; switch 20 cases
  0806081E  5CD8              BHI     def_8060820; jumptable 08060820 default case  ; XREF OUT: 0x080608DA:def_8060820
  08060820  DFE803F0          TBB.W   [PC,R3]; switch jump  ; XREF OUT: 0x08060838:loc_8060838, 0x08060840:loc_8060840, 0x08060848:loc_8060848, 0x08060850:loc_8060850
jpt_8060820:
  08060824  12                DCB 0x12; jump table for switch statement
  08060825  0A                DCB 0xA
  08060826  0E                DCB 0xE
  08060827  12                DCB 0x12
  08060828  16                DCB 0x16
  08060829  1A                DCB 0x1A
  0806082A  1E                DCB 0x1E
  0806082B  22                DCB 0x22
  0806082C  26                DCB 0x26
  0806082D  4B                DCB 0x4B
  0806082E  43                DCB 0x43
  0806082F  2E                DCB 0x2E
  08060830  32                DCB 0x32
  08060831  2A                DCB 0x2A
  08060832  47                DCB 0x47
  08060833  3B                DCB 0x3B
  08060834  3F                DCB 0x3F
  08060835  4F                DCB 0x4F
  08060836  53                DCB 0x53
  08060837  57                DCB 0x57
loc_8060838:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060838  2346              MOV     R3, R4; jumptable 08060820 case 1
  0806083A  BDE81040          POP.W   {R4,LR}
  0806083E  8AE0              B       sub_8060956  ; XREF OUT: 0x08060956:sub_8060956
loc_8060840:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060840  2346              MOV     R3, R4; jumptable 08060820 case 2
  08060842  BDE81040          POP.W   {R4,LR}
  08060846  A4E0              B       sub_8060992  ; XREF OUT: 0x08060992:sub_8060992
loc_8060848:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060848  2246              MOV     R2, R4; jumptable 08060820 cases 0,3
  0806084A  BDE81040          POP.W   {R4,LR}
  0806084E  47E0              B       sub_80608E0  ; XREF OUT: 0x080608E0:sub_80608E0
loc_8060850:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060850  2346              MOV     R3, R4; jumptable 08060820 case 4
  08060852  BDE81040          POP.W   {R4,LR}
  08060856  6CE0              B       sub_8060932  ; XREF OUT: 0x08060932:sub_8060932
loc_8060858:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060858  2346              MOV     R3, R4; jumptable 08060820 case 5
  0806085A  BDE81040          POP.W   {R4,LR}
  0806085E  CAE0              B       sub_80609F6  ; XREF OUT: 0x080609F6:sub_80609F6
loc_8060860:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060860  0223              MOVS    R3, #2; jumptable 08060820 case 6
  08060862  0FF63002          ADR.W   R2, unk_8061094  ; XREF OUT: 0x08061094:unk_8061094
  08060866  12E0              B       loc_806088E  ; XREF OUT: 0x0806088E:loc_806088E
loc_8060868:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060868  2346              MOV     R3, R4; jumptable 08060820 case 7
  0806086A  BDE81040          POP.W   {R4,LR}
  0806086E  AAE0              B       sub_80609C6  ; XREF OUT: 0x080609C6:sub_80609C6
loc_8060870:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060870  2346              MOV     R3, R4; jumptable 08060820 case 8
  08060872  BDE81040          POP.W   {R4,LR}
  08060876  D0E0              B       sub_8060A1A  ; XREF OUT: 0x08060A1A:sub_8060A1A
loc_8060878:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060878  2346              MOV     R3, R4; jumptable 08060820 case 13
  0806087A  BDE81040          POP.W   {R4,LR}
  0806087E  DEE0              B       sub_8060A3E  ; XREF OUT: 0x08060A3E:sub_8060A3E
loc_8060880:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060880  2346              MOV     R3, R4; jumptable 08060820 case 11
  08060882  BDE81040          POP.W   {R4,LR}
  08060886  ECE0              B       sub_8060A62  ; XREF OUT: 0x08060A62:sub_8060A62
loc_8060888:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  08060888  0523              MOVS    R3, #5; jumptable 08060820 case 12
  0806088A  0FF61402          ADR.W   R2, unk_80610A0  ; XREF OUT: 0x080610A0:unk_80610A0
loc_806088E:
  ; XREF IN: 0x08060866(Code_Near_Jump)
  0806088E  00F051FA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060892  FF28              CMP     R0, #0xFF
  08060894  23D0              BEQ     locret_80608DE  ; XREF OUT: 0x080608DE:locret_80608DE
  08060896  6070              STRB    R0, [R4,#1]
  08060898  10BD              POP     {R4,PC}
loc_806089A:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  0806089A  2346              MOV     R3, R4; jumptable 08060820 case 15
  0806089C  BDE81040          POP.W   {R4,LR}
  080608A0  F1E0              B       sub_8060A86  ; XREF OUT: 0x08060A86:sub_8060A86
loc_80608A2:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608A2  2346              MOV     R3, R4; jumptable 08060820 case 16
  080608A4  BDE81040          POP.W   {R4,LR}
  080608A8  23E1              B       sub_8060AF2  ; XREF OUT: 0x08060AF2:sub_8060AF2
loc_80608AA:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608AA  2346              MOV     R3, R4; jumptable 08060820 case 10
  080608AC  BDE81040          POP.W   {R4,LR}
  080608B0  FBE0              B       sub_8060AAA  ; XREF OUT: 0x08060AAA:sub_8060AAA
loc_80608B2:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608B2  2346              MOV     R3, R4; jumptable 08060820 case 14
  080608B4  BDE81040          POP.W   {R4,LR}
  080608B8  2DE1              B       sub_8060B16  ; XREF OUT: 0x08060B16:sub_8060B16
loc_80608BA:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608BA  2346              MOV     R3, R4; jumptable 08060820 case 9
  080608BC  BDE81040          POP.W   {R4,LR}
  080608C0  3BE1              B       sub_8060B3A  ; XREF OUT: 0x08060B3A:sub_8060B3A
loc_80608C2:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608C2  2346              MOV     R3, R4; jumptable 08060820 case 17
  080608C4  BDE81040          POP.W   {R4,LR}
  080608C8  54E1              B       sub_8060B74  ; XREF OUT: 0x08060B74:sub_8060B74
loc_80608CA:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608CA  2346              MOV     R3, R4; jumptable 08060820 case 18
  080608CC  BDE81040          POP.W   {R4,LR}
  080608D0  98E1              B       sub_8060C04  ; XREF OUT: 0x08060C04:sub_8060C04
loc_80608D2:
  ; XREF IN: 0x08060820(Code_Near_Jump)
  080608D2  2346              MOV     R3, R4; jumptable 08060820 case 19
  080608D4  BDE81040          POP.W   {R4,LR}
  080608D8  A6E1              B       sub_8060C28  ; XREF OUT: 0x08060C28:sub_8060C28
def_8060820:
  ; XREF IN: 0x0806081E(Code_Near_Jump)
  080608DA  FF20              MOVS    R0, #0xFF; jumptable 08060820 default case
  080608DC  2070              STRB    R0, [R4]
locret_80608DE:
  ; XREF IN: 0x08060894(Code_Near_Jump)
  080608DE  10BD              POP     {R4,PC}
