; ============================================================================
; Function: sub_2B4D3
; Address:  0x0002B4D3 - 0x0002B505 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x000269E0 (sub_269B9) [Code_Near_Call]
; ============================================================================

sub_2B4D3:
  ; XREF IN: 0x000269E0(Code_Near_Call)
  0002B4D3  EC01BE            amar    *AR0, XAR3
  0002B4D6  B467              amar    *(AR3+T0)
  0002B4D8  90B1              mov     XAR3, AC1
  0002B4DA  043526            bcc     locret_2B503, T1 <= #0  ; XREF OUT: 0x0002B503:locret_2B503
  0002B4DD  7C0001A5          sub     #1, T1, AR2
  0002B4E1  52AE              mov     AR2, BRC0
  0002B4E3  0E001B            rptb    loc_2B501  ; XREF OUT: 0x0002B501:loc_2B501
  0002B4E6  9080              mov     XAR0, AC0
  0002B4E8  1A0020            or      #0, AC0, AC2
  0002B4EB  122814            cmpu    AC2 >= AC1, TC1
  0002B4EE  046410            bcc     loc_2B501, TC1  ; XREF OUT: 0x0002B501:loc_2B501
loc_2B4F1:
  ; XREF IN: 0x0002B4FE(Code_Near_Jump)
  0002B4F1  900B              mov     AC0, XAR3
  0002B4F3  8025C4            mov     *AR1+, *(AR3+T1)
  0002B4F6  90B0              mov     XAR3, AC0
  0002B4F8  1A0020            or      #0, AC0, AC2
  0002B4FB  122414            cmpu    AC2 < AC1, TC1
  0002B4FE  0464F0            bcc     loc_2B4F1, TC1  ; XREF OUT: 0x0002B4F1:loc_2B4F1
loc_2B501:
  ; XREF IN: 0x0002B4EE(Code_Near_Jump), 0x0002B4E3(Data_Informational)
  0002B501  B403              amar    *AR0+
locret_2B503:
  ; XREF IN: 0x0002B4DA(Code_Near_Jump)
  0002B503  4804              ret
