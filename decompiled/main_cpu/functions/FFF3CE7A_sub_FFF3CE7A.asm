; ============================================================================
; Function: sub_FFF3CE7A
; Address:  0xFFF3CE7A - 0xFFF3CECF (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CF6F (sub_FFF3CF18) [Code_Near_Call]
; ============================================================================

sub_FFF3CE7A:
  ; XREF IN: 0xFFF3CF6F(Code_Near_Call)
  FFF3CE7A  6E69              pushm   r6-r9
  FFF3CE7C  5B22              movu.b  r2, r2
  FFF3CE7E  5B44              movu.b  r4, r4
  FFF3CE80  EF16              mov.l   r1, r6
  FFF3CE82  B507              movu.b  arg_0[sp], r7
  FFF3CE84  EF2F              mov.l   r2, r15
  FFF3CE86  EF48              mov.l   r4, r8
  FFF3CE88  6601              mov.l   #0, r1
  FFF3CE8A  4742              cmp     r4, r2
  FFF3CE8C  293E              blt.b   loc_FFF3CECA  ; XREF OUT: 0xFFF3CECA:loc_FFF3CECA
  FFF3CE8E  6619              mov.l   #1, r9
  FFF3CE90  4349              sub     r4, r9
  FFF3CE92  4B92              add     r9, r2
  FFF3CE94  5B31              movu.b  r3, r1
  FFF3CE96  5B24              movu.b  r2, r4
  FFF3CE98  5B66              movu.b  r6, r6
  FFF3CE9A  FC1741            min     r4, r1
  FFF3CE9D  FF0576            sub     r7, r6, r5
  FFF3CEA0  4776              cmp     r7, r6
  FFF3CEA2  2804              bge.b   loc_FFF3CEA6  ; XREF OUT: 0xFFF3CEA6:loc_FFF3CEA6
  FFF3CEA4  6605              mov.l   #0, r5
loc_FFF3CEA6:
  ; XREF IN: 0xFFF3CEA2(Code_Near_Jump)
  FFF3CEA6  5B11              movu.b  r1, r1
  FFF3CEA8  5B55              movu.b  r5, r5
  FFF3CEAA  437F              sub     r7, r15
  FFF3CEAC  FC1751            min     r5, r1
  FFF3CEAF  47F6              cmp     r15, r6
  FFF3CEB1  2A12              bgt.b   loc_FFF3CEC3  ; XREF OUT: 0xFFF3CEC3:loc_FFF3CEC3
  FFF3CEB3  FF2367            add     r6, r7, r3
  FFF3CEB6  6213              add     #1, r3
  FFF3CEB8  6604              mov.l   #0, r4
  FFF3CEBA  4783              cmp     r8, r3
  FFF3CEBC  2907              blt.b   loc_FFF3CEC3  ; XREF OUT: 0xFFF3CEC3:loc_FFF3CEC3
  FFF3CEBE  FF2467            add     r6, r7, r4
  FFF3CEC1  4B94              add     r9, r4
loc_FFF3CEC3:
  ; XREF IN: 0xFFF3CEB1(Code_Near_Jump), 0xFFF3CEBC(Code_Near_Jump)
  FFF3CEC3  5B11              movu.b  r1, r1
  FFF3CEC5  5B44              movu.b  r4, r4
  FFF3CEC7  FC1341            max     r4, r1
loc_FFF3CECA:
  ; XREF IN: 0xFFF3CE8C(Code_Near_Jump)
  FFF3CECA  5B11              movu.b  r1, r1
  FFF3CECC  3F6904            rtsd    #10h, r6-r9
