; ============================================================================
; Function: sub_2A187
; Address:  0x0002A187 - 0x0002A1F8 (size=113 bytes, chunks=1)
; Callers (2):
;   <- 0x00027CC9 (sub_27C6E) [Code_Near_Call]
;   <- 0x0002A216 (sub_2A1F8) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_2A187:
  ; XREF IN: 0x00027CC9(Code_Near_Call), 0x0002A216(Code_Near_Call)
  0002A187  5066              psh     T2
  0002A189  50D5              pshboth XAR5
  0002A18B  50F5              pshboth XAR7
  0002A18D  225C              mov     T1, AR4
  0002A18F  2245              mov     T0, T1
  0002A191  22B4              mov     AR3, T0
  0002A193  4444              sfts    T0, #-1
  0002A195  EC41DE            amar    *AR2, XAR5
  0002A198  B427              amar    *(AR1+T0)
  0002A19A  B4A7              amar    *(AR5+T0)
  0002A19C  EC21FE            amar    *AR1, XAR7
  0002A19F  B4A5              amar    *AR5-
  0002A1A1  B4E5              amar    *AR7-
  0002A1A3  679C              bcc     loc_2A1B4, AR4 != #0  ; XREF OUT: 0x0002A1B4:loc_2A1B4
  0002A1A5  EC01CE            amar    *AR0, XAR4
  0002A1A8  EC00B8            btst    @0, AR3, TC1
  0002A1AB  1450C0            aadd    T1, AR4
  0002A1AE  B485              amar    *AR4-
  0002A1B0  67E4              bcc     loc_2A1C1, TC1  ; XREF OUT: 0x0002A1C1:loc_2A1C1
  0002A1B2  4A15              b       loc_2A1C9  ; XREF OUT: 0x0002A1C9:loc_2A1C9
loc_2A1B4:
  ; XREF IN: 0x0002A1A3(Code_Near_Jump)
  0002A1B4  14C080            aadd    AR4, AR0
  0002A1B7  EC00B8            btst    @0, AR3, TC1
  0002A1BA  EC01CE            amar    *AR0, XAR4
  0002A1BD  B485              amar    *AR4-
  0002A1BF  6474              bcc     loc_2A1C9, !TC1  ; XREF OUT: 0x0002A1C9:loc_2A1C9
loc_2A1C1:
  ; XREF IN: 0x0002A1B0(Code_Near_Jump)
  0002A1C1  4663              bset    FRCT
  0002A1C3  865C9001          mpymr   *AR2(T0), *AR1+, AC0
  0002A1C7  BC03              mov     hi(AC0), *AR0+
loc_2A1C9:
  ; XREF IN: 0x0002A1B2(Code_Near_Jump), 0x0002A1BF(Code_Near_Jump)
  0002A1C9  043418            bcc     loc_2A1E4, T0 <= #0  ; XREF OUT: 0x0002A1E4:loc_2A1E4
  0002A1CC  7C0001A4          sub     #1, T0, AR2
  0002A1D0  52AE              mov     AR2, BRC0
  0002A1D2  ECA17E            amar    *AR5, XCDP
  0002A1D5  F506024098        or      #240h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002A1DA  4A84              rptblocal loc_2A1E0  ; XREF OUT: 0x0002A1E0:loc_2A1E0
  0002A1DC  8227A211          mpyr    *AR1+, *CDP-, AC1
loc_2A1E0:
  ; XREF IN: 0x0002A1DA(Data_Informational)
  0002A1E0  8B06              mov     hi(AC1), *AR0+
  0002A1E2  2DBC              || mov hi(AC0), *AR4-
loc_2A1E4:
  ; XREF IN: 0x0002A1C9(Code_Near_Jump)
  0002A1E4  4662              bclr    FRCT
  0002A1E6  4692              bclr    SATD
  0002A1E8  3C04              mov     #0, T0
  0002A1EA  27B5              || sub AR3, T1
  0002A1EC  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002A1F0  50F4              popboth XAR7
  0002A1F2  50D4              popboth XAR5
  0002A1F4  5062              pop     T2
  0002A1F6  4804              ret
