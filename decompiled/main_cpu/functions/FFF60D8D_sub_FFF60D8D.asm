; ============================================================================
; Function: sub_FFF60D8D
; Address:  0xFFF60D8D - 0xFFF60DCD (size=64 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF79182 (sub_FFF79182) [Code_Near_Call]
; ============================================================================

sub_FFF60D8D:
  ; XREF IN: 0xFFF876E8(Data_Offset)
  FFF60D8D  7100CC            add     #-34h, sp, sp
  FFF60D90  AC01              mov.l   34h+arg_8[sp], r1
  FFF60D92  EF02              mov.l   sp, r2
  FFF60D94  050C8301          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF60D98  AC0A              mov.l   34h+arg_C[sp], r2
  FFF60D9A  AA2D              mov.l   24h[r2], r5
  FFF60D9C  7C05              btst    #0, r5
  FFF60D9E  17                beq.s   loc_FFF60DA5  ; XREF OUT: 0xFFF60DA5:loc_FFF60DA5
  FFF60D9F  F92A040001        mov.l   #100h, 10h[r2]
  FFF60DA4  0E                bra.s   loc_FFF60DAA  ; XREF OUT: 0xFFF60DAA:loc_FFF60DAA
loc_FFF60DA5:
  ; XREF IN: 0xFFF60D9E(Code_Near_Jump)
  FFF60DA5  F92A048001        mov.l   #180h, 10h[r2]
loc_FFF60DAA:
  ; XREF IN: 0xFFF60DA4(Code_Near_Jump)
  FFF60DAA  A9A5              mov.l   18h[r2], r5
  FFF60DAC  6105              cmp     #0, r5
  FFF60DAE  1D                bne.s   loc_FFF60DB3  ; XREF OUT: 0xFFF60DB3:loc_FFF60DB3
  FFF60DAF  E5020606          mov.l   34h+var_1C[sp], 18h[r2]
loc_FFF60DB3:
  ; XREF IN: 0xFFF60DAE(Code_Near_Jump)
  FFF60DB3  A9AD              mov.l   1Ch[r2], r5
  FFF60DB5  6105              cmp     #0, r5
  FFF60DB7  1D                bne.s   loc_FFF60DBC  ; XREF OUT: 0xFFF60DBC:loc_FFF60DBC
  FFF60DB8  E5020707          mov.l   34h+var_18[sp], 1Ch[r2]
loc_FFF60DBC:
  ; XREF IN: 0xFFF60DB7(Code_Near_Jump)
  FFF60DBC  AA25              mov.l   20h[r2], r5
  FFF60DBE  6105              cmp     #0, r5
  FFF60DC0  1D                bne.s   loc_FFF60DC5  ; XREF OUT: 0xFFF60DC5:loc_FFF60DC5
  FFF60DC1  E5020808          mov.l   34h+var_14[sp], 20h[r2]
loc_FFF60DC5:
  ; XREF IN: 0xFFF60DC0(Code_Near_Jump)
  FFF60DC5  AC01              mov.l   34h+arg_8[sp], r1
  FFF60DC7  05BB8301          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
  FFF60DCB  670D              rtsd    #0Dh
