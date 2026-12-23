; ============================================================================
; Function: sub_FFF23DA8
; Address:  0xFFF23DA8 - 0xFFF23E4F (size=167 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF23FCF (sub_FFF23FCF) [Code_Near_Call]
;   -> 0xFFF16B6C (sub_FFF16B6C) [Code_Near_Call]
;   -> 0xFFF16AB2 (sub_FFF16AB2) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
; ============================================================================

sub_FFF23DA8:
  ; XREF IN: 0xFFF7F974(Data_Offset)
  FFF23DA8  7EA6              push.l  r6
  FFF23DAA  6040              sub     #4, sp
  FFF23DAC  FB3240050000      mov.l   #byte_540, r3  ; XREF OUT: 0x00000540:byte_540
  FFF23DB2  B0B5              movu.b  2[r3], r5
  FFF23DB4  6616              mov.l   #1, r6
  FFF23DB6  6105              cmp     #0, r5
  FFF23DB8  1E                bne.s   loc_FFF23DBE  ; XREF OUT: 0xFFF23DBE:loc_FFF23DBE
  FFF23DB9  391602            bsr.w   sub_FFF23FCF  ; XREF OUT: 0xFFF23FCF:sub_FFF23FCF
  FFF23DBC  2E78              bra.b   loc_FFF23E34  ; XREF OUT: 0xFFF23E34:loc_FFF23E34
loc_FFF23DBE:
  ; XREF IN: 0xFFF23DB8(Code_Near_Jump)
  FFF23DBE  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF23DC4  5A450101          movu.b  101h[r4], r5
  FFF23DC8  6115              cmp     #1, r5
  FFF23DCA  212F              bne.b   loc_FFF23DF9  ; XREF OUT: 0xFFF23DF9:loc_FFF23DF9
  FFF23DCC  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23DD2  F456              btst    #6, [r5].b
  FFF23DD4  FCDB42            scgeu.l r4
  FFF23DD7  714300            add     #0, r4, r3
  FFF23DDA  2167              bne.b   loc_FFF23E41  ; XREF OUT: 0xFFF23E41:loc_FFF23E41
  FFF23DDC  EF02              mov.l   sp, r2
  FFF23DDE  6601              mov.l   #0, r1
  FFF23DE0  058C2DFF          bsr.a   sub_FFF16B6C  ; XREF OUT: 0xFFF16B6C:sub_FFF16B6C
  FFF23DE4  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23DEA  F456              btst    #6, [r5].b
  FFF23DEC  FCDB52            scgeu.l r5
  FFF23DEF  EF53              mov.l   r5, r3
  FFF23DF1  6111              cmp     #1, r1
  FFF23DF3  204E              beq.b   loc_FFF23E41  ; XREF OUT: 0xFFF23E41:loc_FFF23E41
  FFF23DF5  6626              mov.l   #2, r6
  FFF23DF7  2E4A              bra.b   loc_FFF23E41  ; XREF OUT: 0xFFF23E41:loc_FFF23E41
loc_FFF23DF9:
  ; XREF IN: 0xFFF23DCA(Code_Near_Jump)
  FFF23DF9  6155              cmp     #5, r5
  FFF23DFB  2409              bgtu.b  loc_FFF23E04  ; XREF OUT: 0xFFF23E04:loc_FFF23E04
  FFF23DFD  5835              movu.b  [r3], r5
  FFF23DFF  755522            cmp     #22h, r5 ; '"'
  FFF23E02  2125              bne.b   loc_FFF23E27  ; XREF OUT: 0xFFF23E27:loc_FFF23E27
loc_FFF23E04:
  ; XREF IN: 0xFFF23DFB(Code_Near_Jump)
  FFF23E04  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23E0A  F456              btst    #6, [r5].b
  FFF23E0C  FCDB52            scgeu.l r5
  FFF23E0F  715300            add     #0, r5, r3
  FFF23E12  212F              bne.b   loc_FFF23E41  ; XREF OUT: 0xFFF23E41:loc_FFF23E41
  FFF23E14  059E2CFF          bsr.a   sub_FFF16AB2  ; XREF OUT: 0xFFF16AB2:sub_FFF16AB2
  FFF23E18  FB42FCAA0000      mov.l   #byte_AAFC, r4  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23E1E  F446              btst    #6, [r4].b
  FFF23E20  FCDB52            scgeu.l r5
  FFF23E23  EF16              mov.l   r1, r6
  FFF23E25  2E1A              bra.b   loc_FFF23E3F  ; XREF OUT: 0xFFF23E3F:loc_FFF23E3F
loc_FFF23E27:
  ; XREF IN: 0xFFF23E02(Code_Near_Jump)
  FFF23E27  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23E2D  F056              bset    #6, [r5].b
  FFF23E2F  39529A            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF23E32  6606              mov.l   #0, r6
loc_FFF23E34:
  ; XREF IN: 0xFFF23DBC(Code_Near_Jump)
  FFF23E34  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23E3A  F456              btst    #6, [r5].b
  FFF23E3C  FCDB52            scgeu.l r5
loc_FFF23E3F:
  ; XREF IN: 0xFFF23E25(Code_Near_Jump)
  FFF23E3F  EF53              mov.l   r5, r3
loc_FFF23E41:
  ; XREF IN: 0xFFF23DDA(Code_Near_Jump), 0xFFF23DF3(Code_Near_Jump), 0xFFF23DF7(Code_Near_Jump), 0xFFF23E12(Code_Near_Jump)
  FFF23E41  5B33              movu.b  r3, r3
  FFF23E43  EF61              mov.l   r6, r1
  FFF23E45  6103              cmp     #0, r3
  FFF23E47  13                beq.s   loc_FFF23E4A  ; XREF OUT: 0xFFF23E4A:loc_FFF23E4A
  FFF23E48  6601              mov.l   #0, r1
loc_FFF23E4A:
  ; XREF IN: 0xFFF23E47(Code_Near_Jump)
  FFF23E4A  5B11              movu.b  r1, r1
  FFF23E4C  3F6602            rtsd    #8, r6-r6
