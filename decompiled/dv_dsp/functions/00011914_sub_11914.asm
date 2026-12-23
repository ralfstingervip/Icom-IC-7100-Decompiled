; ============================================================================
; Function: sub_11914
; Address:  0x00011914 - 0x00011980 (size=108 bytes, chunks=1)
; Callers (1):
;   <- 0x00011982 (sub_11980) [Code_Near_Call]
; ============================================================================

sub_11914:
  ; XREF IN: 0x00011982(Code_Near_Call)
  00011914  5066              psh     T2
  00011916  50D5              pshboth XAR5
  00011918  50E5              pshboth XAR6
  0001191A  EC319E0045AE      amar    *(#word_8B5C), XAR1  ; XREF OUT: 0x00008B5C:word_8B5C
  00011920  EC21BE            amar    *AR1, XAR3
  00011923  1452B4            aadd    #52h, AR3
  00011926  147B94            aadd    #7Bh, AR1
  00011929  EC21CE            amar    *AR1, XAR4
  0001192C  EC61EE            amar    *AR3, XAR6
  0001192F  170029            || mov #2, BRC0
  00011932  1403C4            aadd    #3, AR4
  00011935  1403B4            aadd    #3, AR3
  00011938  16023A            mov     #23h, BRC1
  0001193B  EC61DE            amar    *AR3, XAR5
  0001193E  0F0032            || rptb loc_11973  ; XREF OUT: 0x00011973:loc_11973
  00011941  ECA1AE            amar    *AR5, XAR2
  00011944  B445              amar    *AR2-
  00011946  EC81BE            amar    *AR4, XAR3
  00011949  B465              amar    *AR3-
  0001194B  0F000F            || rptb loc_1195D  ; XREF OUT: 0x0001195D:loc_1195D
  0001194E  A56F0001          mov     *+AR3(#1), T1
  00011952  A64F0001          mov     *+AR2(#1), T2
  00011956  126C50            cmp     T2 != T1, TC1
  00011959  21                || nop
  0001195A  046413            bcc     loc_11970, TC1  ; XREF OUT: 0x00011970:loc_11970
loc_1195D:
  ; XREF IN: 0x0001194B(Data_Informational)
  0001195D  20                nop
  0001195E  126C50            cmp     T2 != T1, TC1
  00011961  21                || nop
  00011962  6664              bcc     loc_11970, TC1  ; XREF OUT: 0x00011970:loc_11970
  00011964  ECC1BE            amar    *AR6, XAR3
  00011967  4D28              || rpt #28h
  00011969  802594            mov     *AR1+, *AR3+
  0001196C  4A08              b       loc_11978  ; XREF OUT: 0x00011978:loc_11978
  0001196E  3D04              || mov #0, T0
loc_11970:
  ; XREF IN: 0x0001195A(Code_Near_Jump), 0x00011962(Code_Near_Jump)
  00011970  1429C4            aadd    #29h, AR4
loc_11973:
  ; XREF IN: 0x0001193E(Data_Informational)
  00011973  142994            aadd    #29h, AR1
  00011976  3C14              mov     #1, T0
loc_11978:
  ; XREF IN: 0x0001196C(Code_Near_Jump)
  00011978  50E4              popboth XAR6
  0001197A  50D4              popboth XAR5
  0001197C  5062              pop     T2
  0001197E  4804              ret
