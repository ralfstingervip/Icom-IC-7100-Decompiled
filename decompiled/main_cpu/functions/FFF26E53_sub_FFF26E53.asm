; ============================================================================
; Function: sub_FFF26E53
; Address:  0xFFF26E53 - 0xFFF26F21 (size=206 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF26F21 (sub_FFF26F21) [Code_Near_Call]
; ============================================================================

sub_FFF26E53:
  ; XREF IN: 0xFFF84904(Data_Offset)
  FFF26E53  6E69              pushm   r6-r9
  FFF26E55  6040              sub     #4, sp
  FFF26E57  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF26E5D  C050              mov.b   [r5], 4+var_4[sp]
  FFF26E5F  FB9232C30000      mov.l   #byte_C332, r9  ; XREF OUT: 0x0000C332:byte_C332
  FFF26E65  FBF202B30000      mov.l   #byte_B302, r15  ; XREF OUT: 0x0000B302:byte_B302
  FFF26E6B  6601              mov.l   #0, r1
  FFF26E6D  C59FC796          mov.b   0C7h[r9], 96h[r15]
  FFF26E71  EF13              mov.l   r1, r3
  FFF26E73  EF12              mov.l   r1, r2
  FFF26E75  F407              btst    #7, [sp].b
  FFF26E77  2024              beq.b   loc_FFF26E9B  ; XREF OUT: 0xFFF26E9B:loc_FFF26E9B
  FFF26E79  F405              btst    #5, [sp].b
  FFF26E7B  11                beq.s   loc_FFF26E84  ; XREF OUT: 0xFFF26E84:loc_FFF26E84
  FFF26E7C  FB525BA80000      mov.l   #byte_A85B, r5  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF26E82  5852              movu.b  [r5], r2
loc_FFF26E84:
  ; XREF IN: 0xFFF26E7B(Code_Near_Jump)
  FFF26E84  F406              btst    #6, [sp].b
  FFF26E86  14                beq.s   loc_FFF26E8A  ; XREF OUT: 0xFFF26E8A:loc_FFF26E8A
  FFF26E87  6611              mov.l   #1, r1
  FFF26E89  0A                bra.s   loc_FFF26E93  ; XREF OUT: 0xFFF26E93:loc_FFF26E93
loc_FFF26E8A:
  ; XREF IN: 0xFFF26E86(Code_Near_Jump)
  FFF26E8A  FB42F9AE0000      mov.l   #byte_AEF9, r4  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF26E90  F447              btst    #7, [r4].b
  FFF26E92  11                beq.s   loc_FFF26E9B  ; XREF OUT: 0xFFF26E9B:loc_FFF26E9B
loc_FFF26E93:
  ; XREF IN: 0xFFF26E89(Code_Near_Jump)
  FFF26E93  FB525BA80000      mov.l   #byte_A85B, r5  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF26E99  5853              movu.b  [r5], r3
loc_FFF26E9B:
  ; XREF IN: 0xFFF26E77(Code_Near_Jump), 0xFFF26E92(Code_Near_Jump)
  FFF26E9B  C3F1              mov.b   r1, [r15]
  FFF26E9D  C7F297            mov.b   r2, 97h[r15]
  FFF26EA0  C7F398            mov.b   r3, 98h[r15]
  FFF26EA3  6648              mov.l   #4, r8
  FFF26EA5  FB621BBE0000      mov.l   #byte_BE1B, r6  ; XREF OUT: 0x0000BE1B:byte_BE1B
  FFF26EAB  FB7203B30000      mov.l   #byte_B303, r7  ; XREF OUT: 0x0000B303:byte_B303
loc_FFF26EB1:
  ; XREF IN: 0xFFF26ED0(Code_Near_Jump)
  FFF26EB1  5894              movu.b  [r9], r4
  FFF26EB3  EF71              mov.l   r7, r1
  FFF26EB5  6104              cmp     #0, r4
  FFF26EB7  11                beq.s   loc_FFF26EC0  ; XREF OUT: 0xFFF26EC0:loc_FFF26EC0
  FFF26EB8  EF62              mov.l   r6, r2
  FFF26EBA  754313            mov.l   #13h, r3
  FFF26EBD  7F8F              smovf
  FFF26EBF  09                bra.s   loc_FFF26EC8  ; XREF OUT: 0xFFF26EC8:loc_FFF26EC8
loc_FFF26EC0:
  ; XREF IN: 0xFFF26EB7(Code_Near_Jump)
  FFF26EC0  754313            mov.l   #13h, r3
  FFF26EC3  754220            mov.l   #20h, r2 ; ' '
  FFF26EC6  7F88              sstr.b
loc_FFF26EC8:
  ; XREF IN: 0xFFF26EBF(Code_Near_Jump)
  FFF26EC8  717713            add     #13h, r7, r7
  FFF26ECB  716646            add     #46h, r6, r6 ; 'F'
  FFF26ECE  6018              sub     #1, r8
  FFF26ED0  21E1              bne.b   loc_FFF26EB1  ; XREF OUT: 0xFFF26EB1:loc_FFF26EB1
  FFF26ED2  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF26ED8  F457              btst    #7, [r5].b
  FFF26EDA  202C              beq.b   loc_FFF26F06  ; XREF OUT: 0xFFF26F06:loc_FFF26F06
  FFF26EDC  F456              btst    #6, [r5].b
  FFF26EDE  2028              beq.b   loc_FFF26F06  ; XREF OUT: 0xFFF26F06:loc_FFF26F06
  FFF26EE0  FB4254060000      mov.l   #byte_654, r4  ; XREF OUT: 0x00000654:byte_654
  FFF26EE6  FB525DA80000      mov.l   #byte_A85D, r5  ; XREF OUT: 0x0000A85D:byte_A85D
  FFF26EEC  EC42              mov.l   [r4], r2
  FFF26EEE  5854              movu.b  [r5], r4
  FFF26EF0  FB325CA80000      mov.l   #byte_A85C, r3  ; XREF OUT: 0x0000A85C:byte_A85C
  FFF26EF6  4034              sub     [r3], r4
  FFF26EF8  6214              add     #1, r4
  FFF26EFA  FB124FB30000      mov.l   #byte_B34F, r1  ; XREF OUT: 0x0000B34F:byte_B34F
  FFF26F00  6012              sub     #1, r2
  FFF26F02  5B43              movu.b  r4, r3
  FFF26F04  7F8F              smovf
loc_FFF26F06:
  ; XREF IN: 0xFFF26EDA(Code_Near_Jump), 0xFFF26EDE(Code_Near_Jump)
  FFF26F06  FB4259A80000      mov.l   #byte_A859, r4  ; XREF OUT: 0x0000A859:byte_A859
  FFF26F0C  5845              movu.b  [r4], r5
  FFF26F0E  6105              cmp     #0, r5
  FFF26F10  200E              beq.b   loc_FFF26F1E  ; XREF OUT: 0xFFF26F1E:loc_FFF26F1E
  FFF26F12  FB129BB30000      mov.l   #byte_B39B, r1  ; XREF OUT: 0x0000B39B:byte_B39B
  FFF26F18  390900            bsr.w   sub_FFF26F21  ; XREF OUT: 0xFFF26F21:sub_FFF26F21
  FFF26F1B  3F6905            rtsd    #14h, r6-r9
loc_FFF26F1E:
  ; XREF IN: 0xFFF26F10(Code_Near_Jump)
  FFF26F1E  3F6905            rtsd    #14h, r6-r9
