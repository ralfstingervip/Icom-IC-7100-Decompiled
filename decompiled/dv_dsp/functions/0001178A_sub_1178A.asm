; ============================================================================
; Function: sub_1178A
; Address:  0x0001178A - 0x000117C9 (size=63 bytes, chunks=1)
; Callers (2):
;   <- 0x0001183A (sub_11808) [Code_Near_Call]
;   <- 0x0001185C (sub_11808) [Code_Near_Call]
; ============================================================================

sub_1178A:
  ; XREF IN: 0x0001183A(Code_Near_Call), 0x0001185C(Code_Near_Call)
  0001178A  5066              psh     T2
  0001178C  EC01AE            amar    *AR0, XAR2
  0001178F  EC31BE0052D1      amar    *(#word_A5A2), XAR3  ; XREF OUT: 0x0000A5A2:word_A5A2
  00011795  EC61CE            amar    *AR3, XAR4
  00011798  3C04              mov     #0, T0
  0001179A  170079            || mov #7, BRC0
  0001179D  0E0014            rptb    loc_117B6  ; XREF OUT: 0x000117B6:loc_117B6
  000117A0  3D26              || mov #2, T2
  000117A2  8A4205A9          mov     *AR2, T1
  000117A6  125094            cmpu    T1 == AR1, TC1
  000117A9  21                || nop
  000117AA  6464              bcc     loc_117B4, TC1  ; XREF OUT: 0x000117B4:loc_117B4
  000117AC  4014              add     #1, T0
  000117AE  124860            cmp     T0 >= T2, TC1
  000117B1  21                || nop
  000117B2  6264              bcc     loc_117B8, TC1  ; XREF OUT: 0x000117B8:loc_117B8
loc_117B4:
  ; XREF IN: 0x000117AA(Code_Near_Jump)
  000117B4  B483              amar    *AR4+
loc_117B6:
  ; XREF IN: 0x0001179D(Data_Informational)
  000117B6  B443              amar    *AR2+
loc_117B8:
  ; XREF IN: 0x000117B2(Code_Near_Jump)
  000117B8  3C29              mov     #2, AR1
  000117BA  124890            cmp     T0 >= AR1, TC1
  000117BD  21                || nop
  000117BE  62E4              bcc     loc_117C5, TC1  ; XREF OUT: 0x000117C5:loc_117C5
  000117C0  4C07              rpt     #7
  000117C2  806414            mov     *AR3+, *AR0+
loc_117C5:
  ; XREF IN: 0x000117BE(Code_Near_Jump)
  000117C5  5062              pop     T2
  000117C7  4804              ret
