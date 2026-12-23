; ============================================================================
; Function: sub_115F0
; Address:  0x000115F0 - 0x00011645 (size=85 bytes, chunks=1)
; Callers (4):
;   <- 0x0001172D (sub_11713) [Code_Near_Call]
;   <- 0x0001184F (sub_11808) [Code_Near_Call]
;   <- 0x00011870 (sub_11808) [Code_Near_Call]
;   <- 0x000118C2 (sub_11808) [Code_Near_Call]
; ============================================================================

sub_115F0:
  ; XREF IN: 0x0001172D(Code_Near_Call), 0x0001184F(Code_Near_Call), 0x00011870(Code_Near_Call), 0x000118C2(Code_Near_Call)
  000115F0  5066              psh     T2
  000115F2  5076              psh     T3
  000115F4  50D5              pshboth XAR5
  000115F6  3C0C              mov     #0, AR4
  000115F8  3C27              mov     #2, T3
  000115FA  170029            || mov #2, BRC0
  000115FD  16007A            mov     #7, BRC1
  00011600  0E002A            rptb    loc_1162F  ; XREF OUT: 0x0001162F:loc_1162F
  00011603  3D2D              || mov #2, AR5
  00011605  EC01AE            amar    *AR0, XAR2
  00011608  EC21BE            amar    *AR1, XAR3
  0001160B  14C0B0            aadd    AR4, AR3
  0001160E  0E0014            rptb    loc_11627  ; XREF OUT: 0x00011627:loc_11627
  00011611  3D04              || mov #0, T0
  00011613  8A4186A5          mov     *AR2, T2
  00011617  126054            cmpu    T2 == T1, TC1
  0001161A  21                || nop
  0001161B  6464              bcc     loc_11625, TC1  ; XREF OUT: 0x00011625:loc_11625
  0001161D  4014              add     #1, T0
  0001161F  124870            cmp     T0 >= T3, TC1
  00011622  21                || nop
  00011623  6264              bcc     loc_11629, TC1  ; XREF OUT: 0x00011629:loc_11629
loc_11625:
  ; XREF IN: 0x0001161B(Code_Near_Jump)
  00011625  B463              amar    *AR3+
loc_11627:
  ; XREF IN: 0x0001160E(Data_Informational)
  00011627  B443              amar    *AR2+
loc_11629:
  ; XREF IN: 0x00011623(Code_Near_Jump)
  00011629  1244D0            cmp     T0 < AR5, TC1
  0001162C  21                || nop
  0001162D  6364              bcc     loc_11635, TC1  ; XREF OUT: 0x00011635:loc_11635
loc_1162F:
  ; XREF IN: 0x00011600(Data_Informational)
  0001162F  7B0029CC          add     #29h, AR4
  00011633  4A08              b       loc_1163D  ; XREF OUT: 0x0001163D:loc_1163D
loc_11635:
  ; XREF IN: 0x0001162D(Code_Near_Jump)
  00011635  14C090            aadd    AR4, AR1
  00011638  4D07              || rpt #7
  0001163A  802414            mov     *AR1+, *AR0+
loc_1163D:
  ; XREF IN: 0x00011633(Code_Near_Jump)
  0001163D  50D4              popboth XAR5
  0001163F  5072              pop     T3
  00011641  5062              pop     T2
  00011643  4804              ret
