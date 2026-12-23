; ============================================================================
; Function: sub_25B0D
; Address:  0x00025B0D - 0x00025B52 (size=69 bytes, chunks=1)
; Callers (2):
;   <- 0x00025B52 (sub_25B52) [Code_Near_Jump]
;   <- 0x00025E02 (sub_25D72) [Code_Near_Call]
; ============================================================================

sub_25B0D:
  ; XREF IN: 0x00025E02(Code_Near_Call)
  00025B0D  04343E            bcc     loc_25B4E, T0 <= #0  ; XREF OUT: 0x00025B4E:loc_25B4E
  00025B10  7C0001C4          sub     #1, T0, AR4
  00025B14  52CE              mov     AR4, BRC0
  00025B16  909B              mov     XAR1, XAR3
  00025B18  908A              mov     XAR0, XAR2
  00025B1A  401B              add     #1, AR3
  00025B1C  401A              add     #1, AR2
  00025B1E  3E15              mov     #-1, T1
  00025B20  3E24              mov     #-2, T0
  00025B22  4692              bclr    SATD
  00025B24  A001              mov     *AR0, AC0
  00025B26  D62110            add     *AR1, AC0, AC1
  00025B29  5E80              nop_16
  00025B2B  21                || nop
  00025B2C  4A98              rptblocal loc_25B48  ; XREF OUT: 0x00025B48:loc_25B48
  00025B2E  5F80              || nop_16
  00025B30  D82320            sub     AC0, *AR1+, AC2
  00025B33  8A20              mov     *AR1, AC0
  00025B35  10E750            || mov AC1 << T1, *AR0+
  00025B38  8D00A6            add     *AR0, AC0, AC2
  00025B3B  E72090            || mov AC2 << T1, *AR1-
  00025B3E  8D00B8            sub     AC0, *AR0, AC1
  00025B41  E71090            || mov AC2 << T1, *(AR1+T0)
  00025B44  A00D0001          mov     *AR0(#1), AC0
loc_25B48:
  ; XREF IN: 0x00025B2C(Data_Informational)
  00025B48  8D2016            add     *AR1, AC0, AC1
  00025B4B  E71050            || mov AC1 << T1, *AR0+
loc_25B4E:
  ; XREF IN: 0x00025B0D(Code_Near_Jump), 0x00025B52(Code_Near_Jump)
  00025B4E  4692              bclr    SATD
  00025B50  4804              ret
