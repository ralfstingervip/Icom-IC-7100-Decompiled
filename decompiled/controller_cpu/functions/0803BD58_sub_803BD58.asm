; ============================================================================
; Function: sub_803BD58
; Address:  0x0803BD58 - 0x0803BDA6 (size=78 bytes, chunks=1)
; Callers (8):
;   <- 0x08034F86 (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035124 (sub_8035074) [Code_Near_Call]
;   <- 0x08035F02 (sub_8035E50) [Code_Near_Call]
;   <- 0x0803604C (sub_8035E50) [Code_Near_Call]
;   <- 0x08036462 (sub_8036142) [Code_Near_Call]
;   <- 0x0803784E (sub_8036142) [Code_Near_Call]
;   <- 0x0803795E (sub_8036142) [Code_Near_Call]
;   <- 0x08037AE2 (sub_8036142) [Code_Near_Call]
; Callees (8):
;   -> 0x0803C1F4 (sub_803C1F4) [Code_Near_Jump]
;   -> 0x0803C704 (sub_803C704) [Code_Near_Jump]
;   -> 0x0803C850 (sub_803C850) [Code_Near_Jump]
;   -> 0x0803C9E0 (sub_803C9E0) [Code_Near_Jump]
;   -> 0x0803CA42 (sub_803CA42) [Code_Near_Jump]
;   -> 0x0803CECC (sub_803CECC) [Code_Near_Jump]
;   -> 0x0803D0CC (sub_803D0CC) [Code_Near_Jump]
;   -> 0x0803D1DE (sub_803D1DE) [Code_Near_Jump]
; ============================================================================

sub_803BD58:
  ; XREF IN: 0x08034F86(Code_Near_Call), 0x08035124(Code_Near_Call), 0x08035F02(Code_Near_Call), 0x0803604C(Code_Near_Call), 0x08036462(Code_Near_Call), 0x0803784E(Code_Near_Call), 0x0803795E(Code_Near_Call), 0x08037AE2(Code_Near_Call)
  0803BD58  18B4              PUSH    {R3,R4}
  0803BD5A  0C46              MOV     R4, R1
  0803BD5C  1146              MOV     R1, R2
  0803BD5E  1A46              MOV     R2, R3
  0803BD60  641E              SUBS    R4, R4, #1; switch 9 cases
  0803BD62  082C              CMP     R4, #8
  0803BD64  1DD8              BHI     def_803BD66; jumptable 0803BD66 default case, case 3  ; XREF OUT: 0x0803BDA2:def_803BD66
  0803BD66  DFE804F0          TBB.W   [PC,R4]; switch jump  ; XREF OUT: 0x0803BD74:loc_803BD74, 0x0803BD78:loc_803BD78, 0x0803BD7E:loc_803BD7E, 0x0803BD84:loc_803BD84
jpt_803BD66:
  0803BD6A  05                DCB 5; jump table for switch statement
  0803BD6B  07                DCB 7
  0803BD6C  1C                DCB 0x1C
  0803BD6D  0A                DCB 0xA
  0803BD6E  0D                DCB 0xD
  0803BD6F  10                DCB 0x10
  0803BD70  13                DCB 0x13
  0803BD71  16                DCB 0x16
  0803BD72  19                DCB 0x19
  0803BD73  00                ALIGN 2
loc_803BD74:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD74  18BC              POP     {R3,R4}; jumptable 0803BD66 case 1
  0803BD76  3DE2              B       sub_803C1F4  ; XREF OUT: 0x0803C1F4:sub_803C1F4
loc_803BD78:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD78  18BC              POP     {R3,R4}; jumptable 0803BD66 case 2
  0803BD7A  00F0C3BC          B.W     sub_803C704  ; XREF OUT: 0x0803C704:sub_803C704
loc_803BD7E:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD7E  18BC              POP     {R3,R4}; jumptable 0803BD66 case 4
  0803BD80  00F066BD          B.W     sub_803C850  ; XREF OUT: 0x0803C850:sub_803C850
loc_803BD84:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD84  18BC              POP     {R3,R4}; jumptable 0803BD66 case 5
  0803BD86  00F02BBE          B.W     sub_803C9E0  ; XREF OUT: 0x0803C9E0:sub_803C9E0
loc_803BD8A:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD8A  18BC              POP     {R3,R4}; jumptable 0803BD66 case 6
  0803BD8C  00F059BE          B.W     sub_803CA42  ; XREF OUT: 0x0803CA42:sub_803CA42
loc_803BD90:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD90  18BC              POP     {R3,R4}; jumptable 0803BD66 case 7
  0803BD92  01F09BB8          B.W     sub_803CECC  ; XREF OUT: 0x0803CECC:sub_803CECC
loc_803BD96:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD96  18BC              POP     {R3,R4}; jumptable 0803BD66 case 8
  0803BD98  01F098B9          B.W     sub_803D0CC  ; XREF OUT: 0x0803D0CC:sub_803D0CC
loc_803BD9C:
  ; XREF IN: 0x0803BD66(Code_Near_Jump)
  0803BD9C  18BC              POP     {R3,R4}; jumptable 0803BD66 case 9
  0803BD9E  01F01EBA          B.W     sub_803D1DE  ; XREF OUT: 0x0803D1DE:sub_803D1DE
def_803BD66:
  ; XREF IN: 0x0803BD64(Code_Near_Jump), 0x0803BD66(Code_Near_Jump)
  0803BDA2  11BC              POP     {R0,R4}; jumptable 0803BD66 default case, case 3
  0803BDA4  7047              BX      LR
