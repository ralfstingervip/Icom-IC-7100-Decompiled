; ============================================================================
; Function: sub_FFF54EA6
; Address:  0xFFF54EA6 - 0xFFF54F27 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54F3F (sub_FFF54F27) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF54F43 (sub_FFF54F43) [Code_Near_Call]
;   -> 0xFFF50546 (sub_FFF50546) [Code_Near_Call]
;   -> 0xFFF52B27 (sub_FFF52B27) [Code_Near_Call]
; ============================================================================

sub_FFF54EA6:
  ; XREF IN: 0xFFF54F3F(Code_Near_Jump)
  FFF54EA6  7EA6              push.l  r6
  FFF54EA8  6080              sub     #8, sp
  FFF54EAA  399900            bsr.w   sub_FFF54F43  ; XREF OUT: 0xFFF54F43:sub_FFF54F43
  FFF54EAD  6101              cmp     #0, r1
  FFF54EAF  2075              beq.b   loc_FFF54F24  ; XREF OUT: 0xFFF54F24:loc_FFF54F24
  FFF54EB1  FBF2B80D0000      mov.l   #byte_DB8, r15  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF54EB7  ECF5              mov.l   [r15], r5
  FFF54EB9  6105              cmp     #0, r5
  FFF54EBB  2169              bne.b   loc_FFF54F24  ; XREF OUT: 0xFFF54F24:loc_FFF54F24
  FFF54EBD  6606              mov.l   #0, r6
  FFF54EBF  0587B6FF          bsr.a   sub_FFF50546  ; XREF OUT: 0xFFF50546:sub_FFF50546
  FFF54EC3  C306              mov.b   r6, 8+var_8[sp]
  FFF54EC5  A009              mov.l   r1, 8+var_4[sp]
  FFF54EC7  FB22BA420000      mov.l   #byte_42BA, r2  ; XREF OUT: 0x000042BA:byte_42BA
loc_FFF54ECD:
  ; XREF IN: 0xFFF54EFC(Code_Near_Jump)
  FFF54ECD  B82B              movu.w  2[r2], r3
  FFF54ECF  06C423            cmp     [r2].uw, r3
  FFF54ED2  202C              beq.b   loc_FFF54EFE  ; XREF OUT: 0xFFF54EFE:loc_FFF54EFE
  FFF54ED4  FB42D83F0000      mov.l   #byte_3FD8, r4  ; XREF OUT: 0x00003FD8:byte_3FD8
  FFF54EDA  FEC345            movu.b  [r3, r4], r5
  FFF54EDD  FD2015            mov.b   r5, [r1+]
  FFF54EE0  B82C              movu.w  2[r2], r4
  FFF54EE2  A009              mov.l   r1, 8+var_4[sp]
  FFF54EE4  6214              add     #1, r4
  FFF54EE6  902C              mov.w   r4, 2[r2]
  FFF54EE8  5F44              movu.w  r4, r4
  FFF54EEA  7604E202          cmp     #2E2h, r4
  FFF54EEE  2305              bltu.b  loc_FFF54EF3  ; XREF OUT: 0xFFF54EF3:loc_FFF54EF3
  FFF54EF0  3D2100            mov.w   #0, 2[r2]
loc_FFF54EF3:
  ; XREF IN: 0xFFF54EEE(Code_Near_Jump)
  FFF54EF3  6216              add     #1, r6
  FFF54EF5  C306              mov.b   r6, 8+var_8[sp]
  FFF54EF7  5B66              movu.b  r6, r6
  FFF54EF9  75564B            cmp     #4Bh, r6 ; 'K'
  FFF54EFC  29D1              blt.b   loc_FFF54ECD  ; XREF OUT: 0xFFF54ECD:loc_FFF54ECD
loc_FFF54EFE:
  ; XREF IN: 0xFFF54ED2(Code_Near_Jump)
  FFF54EFE  6106              cmp     #0, r6
  FFF54F00  2024              beq.b   loc_FFF54F24  ; XREF OUT: 0xFFF54F24:loc_FFF54F24
  FFF54F02  F81400            mov.b   #0, [r1]
  FFF54F05  7FB8              clrpsw  i
loc_FFF54F07:
  ; XREF IN: 0xFFF54F0C(Code_Near_Jump)
  FFF54F07  FD6A05            mvfc    psw, r5
  FFF54F0A  7D05              btst    #10h, r5
  FFF54F0C  21FB              bne.b   loc_FFF54F07  ; XREF OUT: 0xFFF54F07:loc_FFF54F07
  FFF54F0E  FBF2B80D0000      mov.l   #byte_DB8, r15  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF54F14  6611              mov.l   #1, r1
  FFF54F16  F9F4D000          mov.b   #0, 0D0h[r15]
  FFF54F1A  E3F1              mov.l   r1, [r15]
  FFF54F1C  7FA8              setpsw  i
  FFF54F1E  EF12              mov.l   r1, r2
  FFF54F20  0507DCFF          bsr.a   sub_FFF52B27  ; XREF OUT: 0xFFF52B27:sub_FFF52B27
loc_FFF54F24:
  ; XREF IN: 0xFFF54EAF(Code_Near_Jump), 0xFFF54EBB(Code_Near_Jump), 0xFFF54F00(Code_Near_Jump)
  FFF54F24  3F6603            rtsd    #0Ch, r6-r6
