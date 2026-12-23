; ============================================================================
; Function: sub_FFF60DFF
; Address:  0xFFF60DFF - 0xFFF60E50 (size=81 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF78142 (sub_FFF78142) [Code_Near_Call]
;   -> 0xFFF782BC (sub_FFF782BC) [Code_Near_Call]
; ============================================================================

sub_FFF60DFF:
  ; XREF IN: 0xFFF87714(Data_Offset)
  FFF60DFF  6E68              pushm   r6-r8
  FFF60E01  A98E              mov.l   arg_C[sp], r6
  FFF60E03  AA0C              mov.l   arg_14[sp], r4
  FFF60E05  AA03              mov.l   arg_10[sp], r3
  FFF60E07  A981              mov.l   arg_8[sp], r1
  FFF60E09  F84600            mov.l   #0, [r4]
  FFF60E0C  EF62              mov.l   r6, r2
  FFF60E0E  6608              mov.l   #0, r8
  FFF60E10  05327301          bsr.a   sub_FFF78142  ; XREF OUT: 0xFFF78142:sub_FFF78142
  FFF60E14  EF87              mov.l   r8, r7
  FFF60E16  6101              cmp     #0, r1
  FFF60E18  2B2A              ble.b   loc_FFF60E42  ; XREF OUT: 0xFFF60E42:loc_FFF60E42
  FFF60E1A  AA0C              mov.l   arg_14[sp], r4
  FFF60E1C  2E16              bra.b   loc_FFF60E32  ; XREF OUT: 0xFFF60E32:loc_FFF60E32
loc_FFF60E1E:
  ; XREF IN: 0xFFF60E34(Code_Near_Jump)
  FFF60E1E  5865              movu.b  [r6], r5
  FFF60E20  6217              add     #1, r7
  FFF60E22  61A5              cmp     #0Ah, r5
  FFF60E24  1E                bne.s   loc_FFF60E2A  ; XREF OUT: 0xFFF60E2A:loc_FFF60E2A
  FFF60E25  F86400            mov.b   #0, [r6]
  FFF60E28  2E0E              bra.b   loc_FFF60E36  ; XREF OUT: 0xFFF60E36:loc_FFF60E36
loc_FFF60E2A:
  ; XREF IN: 0xFFF60E24(Code_Near_Jump)
  FFF60E2A  EC45              mov.l   [r4], r5
  FFF60E2C  6216              add     #1, r6
  FFF60E2E  6215              add     #1, r5
  FFF60E30  E345              mov.l   r5, [r4]
loc_FFF60E32:
  ; XREF IN: 0xFFF60E1C(Code_Near_Jump)
  FFF60E32  4717              cmp     r1, r7
  FFF60E34  29EA              blt.b   loc_FFF60E1E  ; XREF OUT: 0xFFF60E1E:loc_FFF60E1E
loc_FFF60E36:
  ; XREF IN: 0xFFF60E28(Code_Near_Jump)
  FFF60E36  FF0217            sub     r1, r7, r2
  FFF60E39  A981              mov.l   arg_8[sp], r1
  FFF60E3B  6613              mov.l   #1, r3
  FFF60E3D  057F7401          bsr.a   sub_FFF782BC  ; XREF OUT: 0xFFF782BC:sub_FFF782BC
  FFF60E41  0A                bra.s   loc_FFF60E4B  ; XREF OUT: 0xFFF60E4B:loc_FFF60E4B
loc_FFF60E42:
  ; XREF IN: 0xFFF60E18(Code_Near_Jump)
  FFF60E42  6101              cmp     #0, r1
  FFF60E44  1D                bne.s   loc_FFF60E49  ; XREF OUT: 0xFFF60E49:loc_FFF60E49
  FFF60E45  F86400            mov.b   #0, [r6]
  FFF60E48  0B                bra.s   loc_FFF60E4B  ; XREF OUT: 0xFFF60E4B:loc_FFF60E4B
loc_FFF60E49:
  ; XREF IN: 0xFFF60E44(Code_Near_Jump)
  FFF60E49  EF18              mov.l   r1, r8
loc_FFF60E4B:
  ; XREF IN: 0xFFF60E41(Code_Near_Jump), 0xFFF60E48(Code_Near_Jump)
  FFF60E4B  EF81              mov.l   r8, r1
  FFF60E4D  3F6803            rtsd    #0Ch, r6-r8
