; ============================================================================
; Function: sub_FFF79DEA
; Address:  0xFFF79DEA - 0xFFF79E25 (size=59 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF71A5E (sub_FFF71A5E) [Code_Near_Call]
;   -> 0xFFF718BC (sub_FFF718BC) [Code_Near_Call]
; ============================================================================

sub_FFF79DEA:
  ; XREF IN: 0xFFF87F50(Data_Offset)
  FFF79DEA  6E67              pushm   r6-r7
  FFF79DEC  6040              sub     #4, sp
  FFF79DEE  EF02              mov.l   sp, r2
  FFF79DF0  6601              mov.l   #0, r1
  FFF79DF2  EF47              mov.l   r4, r7
  FFF79DF4  EF36              mov.l   r3, r6
  FFF79DF6  05687CFF          bsr.a   sub_FFF71A5E  ; XREF OUT: 0xFFF71A5E:sub_FFF71A5E
  FFF79DFA  5805              movu.b  4+var_4[sp], r5
  FFF79DFC  6115              cmp     #1, r5
  FFF79DFE  211B              bne.b   loc_FFF79E19  ; XREF OUT: 0xFFF79E19:loc_FFF79E19
  FFF79E00  6040              sub     #4, sp
  FFF79E02  A90D              mov.l   8+arg_0[sp], r5
  FFF79E04  F80400            mov.b   #0, 8+var_8[sp]
  FFF79E07  6601              mov.l   #0, r1
  FFF79E09  EF62              mov.l   r6, r2
  FFF79E0B  EF74              mov.l   r7, r4
  FFF79E0D  5F53              movu.w  r5, r3
  FFF79E0F  05AD7AFF          bsr.a   sub_FFF718BC  ; XREF OUT: 0xFFF718BC:sub_FFF718BC
  FFF79E13  6240              add     #4, sp
  FFF79E15  6101              cmp     #0, r1
  FFF79E17  2809              bge.b   loc_FFF79E20  ; XREF OUT: 0xFFF79E20:loc_FFF79E20
loc_FFF79E19:
  ; XREF IN: 0xFFF79DFE(Code_Near_Jump)
  FFF79E19  FB1AFFB9          mov.l   #-4601h, r1
  FFF79E1D  3F6703            rtsd    #0Ch, r6-r7
loc_FFF79E20:
  ; XREF IN: 0xFFF79E17(Code_Near_Jump)
  FFF79E20  A901              mov.l   4+arg_0[sp], r1
  FFF79E22  3F6703            rtsd    #0Ch, r6-r7
