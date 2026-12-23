; ============================================================================
; Function: sub_2B566
; Address:  0x0002B566 - 0x0002B593 (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0x000267EB (sub_26766) [Code_Near_Call]
;   <- 0x0002B189 (sub_2B133) [Code_Near_Call]
; ============================================================================

sub_2B566:
  ; XREF IN: 0x000267EB(Code_Near_Call), 0x0002B189(Code_Near_Call)
  0002B566  B405              amar    *AR0-
  0002B568  053426            || bcc locret_2B591, T0 <= #0  ; XREF OUT: 0x0002B591:locret_2B591
  0002B56B  7C0001B4          sub     #1, T0, AR3
  0002B56F  2350              || mov T1, AC0
  0002B571  100504            sfts    AC0, #4
  0002B574  53BE              || mov AR3, BRC0
  0002B576  76361918          mov     #3619h, AC1
  0002B57A  2305              || mov AC0, T1
  0002B57C  4A8D              rptblocal loc_2B58D  ; XREF OUT: 0x0002B58D:loc_2B58D
  0002B57E  3D0A              || mov #0, AR2
  0002B580  7900AD46          mack    T1, #0ADh, AC1, AC0
  0002B584  B403              amar    *AR0+
  0002B586  2305              || mov AC0, T1
  0002B588  D701C9            sub     *AR0, AR1, AR4
  0002B58B  9EA5              xccpart T1 < #0
loc_2B58D:
  ; XREF IN: 0x0002B57C(Data_Informational)
  0002B58D  CC01              mov     AR4, *AR0
  0002B58F  9EA5              xccpart T1 < #0
locret_2B591:
  ; XREF IN: 0x0002B568(Code_Near_Jump)
  0002B591  4804              ret
