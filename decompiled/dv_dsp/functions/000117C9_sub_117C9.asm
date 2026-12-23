; ============================================================================
; Function: sub_117C9
; Address:  0x000117C9 - 0x00011808 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0x000118AD (sub_11808) [Code_Near_Call]
; ============================================================================

sub_117C9:
  ; XREF IN: 0x000118AD(Code_Near_Call)
  000117C9  5066              psh     T2
  000117CB  EC01AE            amar    *AR0, XAR2
  000117CE  EC31BE0052C9      amar    *(#word_A592), XAR3  ; XREF OUT: 0x0000A592:word_A592
  000117D4  EC61CE            amar    *AR3, XAR4
  000117D7  3C04              mov     #0, T0
  000117D9  170079            || mov #7, BRC0
  000117DC  0E0014            rptb    loc_117F5  ; XREF OUT: 0x000117F5:loc_117F5
  000117DF  3D26              || mov #2, T2
  000117E1  8A4205A9          mov     *AR2, T1
  000117E5  125094            cmpu    T1 == AR1, TC1
  000117E8  21                || nop
  000117E9  6464              bcc     loc_117F3, TC1  ; XREF OUT: 0x000117F3:loc_117F3
  000117EB  4014              add     #1, T0
  000117ED  124860            cmp     T0 >= T2, TC1
  000117F0  21                || nop
  000117F1  6264              bcc     loc_117F7, TC1  ; XREF OUT: 0x000117F7:loc_117F7
loc_117F3:
  ; XREF IN: 0x000117E9(Code_Near_Jump)
  000117F3  B483              amar    *AR4+
loc_117F5:
  ; XREF IN: 0x000117DC(Data_Informational)
  000117F5  B443              amar    *AR2+
loc_117F7:
  ; XREF IN: 0x000117F1(Code_Near_Jump)
  000117F7  3C29              mov     #2, AR1
  000117F9  124890            cmp     T0 >= AR1, TC1
  000117FC  21                || nop
  000117FD  62E4              bcc     loc_11804, TC1  ; XREF OUT: 0x00011804:loc_11804
  000117FF  4C07              rpt     #7
  00011801  806414            mov     *AR3+, *AR0+
loc_11804:
  ; XREF IN: 0x000117FD(Code_Near_Jump)
  00011804  5062              pop     T2
  00011806  4804              ret
