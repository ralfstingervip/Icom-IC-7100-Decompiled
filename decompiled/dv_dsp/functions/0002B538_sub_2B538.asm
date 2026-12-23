; ============================================================================
; Function: sub_2B538
; Address:  0x0002B538 - 0x0002B564 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0x0002B15F (sub_2B133) [Code_Near_Call]
; ============================================================================

sub_2B538:
  ; XREF IN: 0x0002B15F(Code_Near_Call)
  0002B538  229A              mov     AR1, AR2
  0002B53A  2341              || mov T0, AC1
  0002B53C  04391D            bcc     loc_2B55E, AR1 <= #0  ; XREF OUT: 0x0002B55E:loc_2B55E
  0002B53F  3D00              || mov #0, AC0
  0002B541  4219              sub     #1, AR1
  0002B543  3C12              mov     #1, AC2
  0002B545  539E              || mov AR1, BRC0
  0002B547  A303              mov     *AR0+, AC3
  0002B549  5DA5              || sfts AC2, T1
  0002B54B  20                nop
  0002B54C  4A8A              rptblocal loc_2B55A  ; XREF OUT: 0x0002B55A:loc_2B55A
  0002B54E  4312              || sub #1, AC2
  0002B550  2813              and     AC1, AC3
  0002B552  103A80            bcnt    AC3, AC2, TC1, T0
  0002B555  180194            and     #1, T0, AR1
  0002B558  4550              || sfts AC0, #1
loc_2B55A:
  ; XREF IN: 0x0002B54C(Data_Informational)
  0002B55A  A303              mov     *AR0+, AC3
  0002B55C  2B90              || or AR1, AC0
loc_2B55E:
  ; XREF IN: 0x0002B53C(Code_Near_Jump)
  0002B55E  22A4              mov     AR2, T0
  0002B560  5C51              sfts    AC1, T0
  0002B562  4804              ret
