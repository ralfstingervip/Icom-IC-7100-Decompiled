; ============================================================================
; Function: sub_FFF59CCB
; Address:  0xFFF59CCB - 0xFFF59D35 (size=106 bytes, chunks=1)
; ============================================================================

sub_FFF59CCB:
  FFF59CCB  6040              sub     #4, sp
  FFF59CCD  FB3297FB0000      mov.l   #byte_FB97, r3  ; XREF OUT: 0x0000FB97:byte_FB97
  FFF59CD3  5834              movu.b  [r3], r4
  FFF59CD5  6214              add     #1, r4
  FFF59CD7  C334              mov.b   r4, [r3]
  FFF59CD9  5B44              movu.b  r4, r4
  FFF59CDB  75541E            cmp     #1Eh, r4
  FFF59CDE  2355              bltu.b  loc_FFF59D33  ; XREF OUT: 0xFFF59D33:loc_FFF59D33
  FFF59CE0  FBF230690000      mov.l   #byte_6930, r15  ; XREF OUT: 0x00006930:byte_6930
  FFF59CE6  5CF5              movu.w  [r15], r5
  FFF59CE8  F83400            mov.b   #0, [r3]
  FFF59CEB  6215              add     #1, r5
  FFF59CED  D3F5              mov.w   r5, [r15]
  FFF59CEF  6604              mov.l   #0, r4
  FFF59CF1  2E39              bra.b   loc_FFF59D2A  ; XREF OUT: 0xFFF59D2A:loc_FFF59D2A
loc_FFF59CF3:
  ; XREF IN: 0xFFF59D31(Code_Near_Jump)
  FFF59CF3  7FB8              clrpsw  i
loc_FFF59CF5:
  ; XREF IN: 0xFFF59CFA(Code_Near_Jump)
  FFF59CF5  FD6A05            mvfc    psw, r5
  FFF59CF8  7D05              btst    #10h, r5
  FFF59CFA  21FB              bne.b   loc_FFF59CF5  ; XREF OUT: 0xFFF59CF5:loc_FFF59CF5
  FFF59CFC  5801              movu.b  4+var_4[sp], r1
  FFF59CFE  FB4264FB0000      mov.l   #byte_FB64, r4  ; XREF OUT: 0x0000FB64:byte_FB64
  FFF59D04  4B14              add     r1, r4
  FFF59D06  5843              movu.b  [r4], r3
  FFF59D08  6113              cmp     #1, r3
  FFF59D0A  211A              bne.b   loc_FFF59D24  ; XREF OUT: 0xFFF59D24:loc_FFF59D24
  FFF59D0C  FB52CC680000      mov.l   #byte_68CC, r5  ; XREF OUT: 0x000068CC:byte_68CC
  FFF59D12  5CF2              movu.w  [r15], r2
  FFF59D14  FED153            movu.w  [r1, r5], r3
  FFF59D17  FF0332            sub     r3, r2, r3
  FFF59D1A  770300E100        cmp     #0E100h, r3
  FFF59D1F  2305              bltu.b  loc_FFF59D24  ; XREF OUT: 0xFFF59D24:loc_FFF59D24
  FFF59D21  F84402            mov.b   #2, [r4]
loc_FFF59D24:
  ; XREF IN: 0xFFF59D0A(Code_Near_Jump), 0xFFF59D1F(Code_Near_Jump)
  FFF59D24  7FA8              setpsw  i
  FFF59D26  5804              movu.b  4+var_4[sp], r4
  FFF59D28  6214              add     #1, r4
loc_FFF59D2A:
  ; XREF IN: 0xFFF59CF1(Code_Near_Jump)
  FFF59D2A  C304              mov.b   r4, 4+var_4[sp]
  FFF59D2C  5B44              movu.b  r4, r4
  FFF59D2E  755432            cmp     #32h, r4 ; '2'
  FFF59D31  23C2              bltu.b  loc_FFF59CF3  ; XREF OUT: 0xFFF59CF3:loc_FFF59CF3
loc_FFF59D33:
  ; XREF IN: 0xFFF59CDE(Code_Near_Jump)
  FFF59D33  6701              rtsd    #1
