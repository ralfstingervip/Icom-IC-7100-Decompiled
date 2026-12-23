; ============================================================================
; Function: sub_FFF237C0
; Address:  0xFFF237C0 - 0xFFF2381A (size=90 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A56F (sub_FFF1A56F) [Code_Near_Call]
;   -> 0xFFF1A68E (sub_FFF1A68E) [Code_Near_Call]
;   -> 0xFFF1A6AC (sub_FFF1A6AC) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF237C0:
  ; XREF IN: 0xFFF237A3(Data_Offset)
  FFF237C0  6E68              pushm   r6-r8
  FFF237C2  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF237C8  B251              movu.b  8[r5], r1
  FFF237CA  F55709            btst    #7, 9[r5].b
  FFF237CD  FCDB22            scgeu.l r2
  FFF237D0  64F1              and     #0Fh, r1
  FFF237D2  05B5ACFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF237D6  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF237DC  B256              movu.b  8[r5], r6
  FFF237DE  EF18              mov.l   r1, r8
  FFF237E0  6846              shlr    #4, r6
  FFF237E2  5B67              movu.b  r6, r7
  FFF237E4  EF72              mov.l   r7, r2
  FFF237E6  05896DFF          bsr.a   sub_FFF1A56F  ; XREF OUT: 0xFFF1A56F:sub_FFF1A56F
  FFF237EA  EF85              mov.l   r8, r5
  FFF237EC  6335              mul     #3, r5
  FFF237EE  5B66              movu.b  r6, r6
  FFF237F0  FB4242C10000      mov.l   #byte_C142, r4  ; XREF OUT: 0x0000C142:byte_C142
  FFF237F6  4B65              add     r6, r5
  FFF237F8  FE0541            mov.b   r1, [r5, r4]
  FFF237FB  EF81              mov.l   r8, r1
  FFF237FD  EF72              mov.l   r7, r2
  FFF237FF  058F6EFF          bsr.a   sub_FFF1A68E  ; XREF OUT: 0xFFF1A68E:sub_FFF1A68E
  FFF23803  05A96EFF          bsr.a   sub_FFF1A6AC  ; XREF OUT: 0xFFF1A6AC:sub_FFF1A6AC
  FFF23807  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2380D  F056              bset    #6, [r5].b
  FFF2380F  F054              bset    #4, [r5].b
  FFF23811  05D4BBFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF23815  6631              mov.l   #3, r1
  FFF23817  3F6803            rtsd    #0Ch, r6-r8
