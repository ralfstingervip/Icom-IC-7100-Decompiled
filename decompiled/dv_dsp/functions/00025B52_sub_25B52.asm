; ============================================================================
; Function: sub_25B52
; Address:  0x00025B52 - 0x00025B96 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0x00025E0F (sub_25D72) [Code_Near_Call]
; Callees (1):
;   -> 0x00025B4E (sub_25B0D) [Code_Near_Jump]
; ============================================================================

sub_25B52:
  ; XREF IN: 0x00025E0F(Code_Near_Call)
  00025B52  0434F9            bcc     loc_25B4E, T0 <= #0  ; XREF OUT: 0x00025B4E:loc_25B4E
  00025B55  7C0001C4          sub     #1, T0, AR4
  00025B59  52CE              mov     AR4, BRC0
  00025B5B  909B              mov     XAR1, XAR3
  00025B5D  908A              mov     XAR0, XAR2
  00025B5F  401B              add     #1, AR3
  00025B61  401A              add     #1, AR2
  00025B63  3E15              mov     #-1, T1
  00025B65  3E24              mov     #-2, T0
  00025B67  4692              bclr    SATD
  00025B69  A001              mov     *AR0, AC0
  00025B6B  D62110            add     *AR1, AC0, AC1
  00025B6E  5E80              nop_16
  00025B70  4A98              rptblocal loc_25B8C  ; XREF OUT: 0x00025B8C:loc_25B8C
  00025B72  5F80              || nop_16
  00025B74  D72320            sub     *AR1+, AC0, AC2
  00025B77  8A20              mov     *AR1, AC0
  00025B79  10E750            || mov AC1 << T1, *AR0+
  00025B7C  8D00A6            add     *AR0, AC0, AC2
  00025B7F  E72090            || mov AC2 << T1, *AR1-
  00025B82  8D00B7            sub     *AR0, AC0, AC1
  00025B85  E71090            || mov AC2 << T1, *(AR1+T0)
  00025B88  A00D0001          mov     *AR0(#1), AC0
loc_25B8C:
  ; XREF IN: 0x00025B70(Data_Informational)
  00025B8C  8D2016            add     *AR1, AC0, AC1
  00025B8F  E71050            || mov AC1 << T1, *AR0+
  00025B92  4692              bclr    SATD
  00025B94  4804              ret
