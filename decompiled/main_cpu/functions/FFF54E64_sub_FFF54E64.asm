; ============================================================================
; Function: sub_FFF54E64
; Address:  0xFFF54E64 - 0xFFF54EA6 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54F3C (sub_FFF54F27) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F46F (sub_FFF4F46F) [Code_Near_Call]
; ============================================================================

sub_FFF54E64:
  ; XREF IN: 0xFFF54F3C(Code_Near_Call)
  FFF54E64  7EA6              push.l  r6
  FFF54E66  6040              sub     #4, sp
  FFF54E68  FBF28C0E0000      mov.l   #byte_E8C, r15  ; XREF OUT: 0x00000E8C:byte_E8C
  FFF54E6E  EDF601            mov.l   4[r15], r6
loc_FFF54E71:
  ; XREF IN: 0xFFF54E9C(Code_Near_Jump), 0xFFF54EA1(Code_Near_Jump)
  FFF54E71  0684F6            cmp     [r15].l, r6
  FFF54E74  202F              beq.b   loc_FFF54EA3  ; XREF OUT: 0xFFF54EA3:loc_FFF54EA3
  FFF54E76  ECF3              mov.l   [r15], r3
  FFF54E78  FB52940E0000      mov.l   #byte_E94, r5  ; XREF OUT: 0x00000E94:byte_E94
  FFF54E7E  FEC354            movu.b  [r3, r5], r4
  FFF54E81  EF01              mov.l   sp, r1
  FFF54E83  C304              mov.b   r4, 4+var_4[sp]
  FFF54E85  6612              mov.l   #1, r2
  FFF54E87  05E8A5FF          bsr.a   sub_FFF4F46F  ; XREF OUT: 0xFFF4F46F:sub_FFF4F46F
  FFF54E8B  FBF28C0E0000      mov.l   #byte_E8C, r15  ; XREF OUT: 0x00000E8C:byte_E8C
  FFF54E91  ECF5              mov.l   [r15], r5
  FFF54E93  6215              add     #1, r5
  FFF54E95  E3F5              mov.l   r5, [r15]
  FFF54E97  ECF5              mov.l   [r15], r5
  FFF54E99  755546            cmp     #46h, r5 ; 'F'
  FFF54E9C  29D5              blt.b   loc_FFF54E71  ; XREF OUT: 0xFFF54E71:loc_FFF54E71
  FFF54E9E  F8F600            mov.l   #0, [r15]
  FFF54EA1  2ED0              bra.b   loc_FFF54E71  ; XREF OUT: 0xFFF54E71:loc_FFF54E71
loc_FFF54EA3:
  ; XREF IN: 0xFFF54E74(Code_Near_Jump)
  FFF54EA3  3F6602            rtsd    #8, r6-r6
