; ============================================================================
; Function: sub_11645
; Address:  0x00011645 - 0x0001169A (size=85 bytes, chunks=1)
; Callers (2):
;   <- 0x0001173D (sub_11713) [Code_Near_Call]
;   <- 0x000118D2 (sub_11808) [Code_Near_Call]
; ============================================================================

sub_11645:
  ; XREF IN: 0x0001173D(Code_Near_Call), 0x000118D2(Code_Near_Call)
  00011645  5066              psh     T2
  00011647  5076              psh     T3
  00011649  50D5              pshboth XAR5
  0001164B  3C0C              mov     #0, AR4
  0001164D  3C27              mov     #2, T3
  0001164F  170029            || mov #2, BRC0
  00011652  1600BA            mov     #0Bh, BRC1
  00011655  0E002A            rptb    loc_11684  ; XREF OUT: 0x00011684:loc_11684
  00011658  3D2D              || mov #2, AR5
  0001165A  EC01AE            amar    *AR0, XAR2
  0001165D  EC21BE            amar    *AR1, XAR3
  00011660  14C0B0            aadd    AR4, AR3
  00011663  0E0014            rptb    loc_1167C  ; XREF OUT: 0x0001167C:loc_1167C
  00011666  3D04              || mov #0, T0
  00011668  8A4186A5          mov     *AR2, T2
  0001166C  126054            cmpu    T2 == T1, TC1
  0001166F  21                || nop
  00011670  6464              bcc     loc_1167A, TC1  ; XREF OUT: 0x0001167A:loc_1167A
  00011672  4014              add     #1, T0
  00011674  124870            cmp     T0 >= T3, TC1
  00011677  21                || nop
  00011678  6264              bcc     loc_1167E, TC1  ; XREF OUT: 0x0001167E:loc_1167E
loc_1167A:
  ; XREF IN: 0x00011670(Code_Near_Jump)
  0001167A  B463              amar    *AR3+
loc_1167C:
  ; XREF IN: 0x00011663(Data_Informational)
  0001167C  B443              amar    *AR2+
loc_1167E:
  ; XREF IN: 0x00011678(Code_Near_Jump)
  0001167E  1244D0            cmp     T0 < AR5, TC1
  00011681  21                || nop
  00011682  6364              bcc     loc_1168A, TC1  ; XREF OUT: 0x0001168A:loc_1168A
loc_11684:
  ; XREF IN: 0x00011655(Data_Informational)
  00011684  7B0029CC          add     #29h, AR4
  00011688  4A08              b       loc_11692  ; XREF OUT: 0x00011692:loc_11692
loc_1168A:
  ; XREF IN: 0x00011682(Code_Near_Jump)
  0001168A  14C090            aadd    AR4, AR1
  0001168D  4D0B              || rpt #0Bh
  0001168F  802414            mov     *AR1+, *AR0+
loc_11692:
  ; XREF IN: 0x00011688(Code_Near_Jump)
  00011692  50D4              popboth XAR5
  00011694  5072              pop     T3
  00011696  5062              pop     T2
  00011698  4804              ret
