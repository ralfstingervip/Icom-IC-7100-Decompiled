; ============================================================================
; Function: sub_2B505
; Address:  0x0002B505 - 0x0002B537 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x0002B1D2 (sub_2B1B9) [Code_Near_Call]
; ============================================================================

sub_2B505:
  ; XREF IN: 0x0002B1D2(Code_Near_Call)
  0002B505  EC21BE            amar    *AR1, XAR3
  0002B508  B467              amar    *(AR3+T0)
  0002B50A  90B1              mov     XAR3, AC1
  0002B50C  043526            bcc     locret_2B535, T1 <= #0  ; XREF OUT: 0x0002B535:locret_2B535
  0002B50F  7C0001A5          sub     #1, T1, AR2
  0002B513  52AE              mov     AR2, BRC0
  0002B515  0E001B            rptb    loc_2B533  ; XREF OUT: 0x0002B533:loc_2B533
  0002B518  9090              mov     XAR1, AC0
  0002B51A  1A0020            or      #0, AC0, AC2
  0002B51D  122814            cmpu    AC2 >= AC1, TC1
  0002B520  046410            bcc     loc_2B533, TC1  ; XREF OUT: 0x0002B533:loc_2B533
loc_2B523:
  ; XREF IN: 0x0002B530(Code_Near_Jump)
  0002B523  900B              mov     AC0, XAR3
  0002B525  807014            mov     *(AR3+T1), *AR0+
  0002B528  90B0              mov     XAR3, AC0
  0002B52A  1A0020            or      #0, AC0, AC2
  0002B52D  122414            cmpu    AC2 < AC1, TC1
  0002B530  0464F0            bcc     loc_2B523, TC1  ; XREF OUT: 0x0002B523:loc_2B523
loc_2B533:
  ; XREF IN: 0x0002B520(Code_Near_Jump), 0x0002B515(Data_Informational)
  0002B533  B423              amar    *AR1+
locret_2B535:
  ; XREF IN: 0x0002B50C(Code_Near_Jump)
  0002B535  4804              ret
