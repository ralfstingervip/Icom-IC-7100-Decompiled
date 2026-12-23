; ============================================================================
; Function: sub_2A0EB
; Address:  0x0002A0EB - 0x0002A187 (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0x0002546D (sub_253D6) [Code_Near_Call]
; Callees (2):
;   -> 0x00024488 (sub_24488) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_2A0EB:
  ; XREF IN: 0x0002546D(Code_Near_Call)
  0002A0EB  3876              psh     T3, T2
  0002A0ED  50D5              pshboth XAR5
  0002A0EF  50E5              pshboth XAR6
  0002A0F1  50F5              pshboth XAR7
  0002A0F3  4EFE              aadd    #-2, SP
  0002A0F5  EC21EE            amar    *AR1, XAR6
  0002A0F8  2347              || mov T0, T3
  0002A0FA  EC01FE            amar    *AR0, XAR7
  0002A0FD  04371B            bcc     loc_2A11B, T3 <= #0  ; XREF OUT: 0x0002A11B:loc_2A11B
  0002A100  7C000197          sub     #1, T3, AR1
  0002A104  529E              mov     AR1, BRC0
  0002A106  76880198          mov     #-77FFh, AR1
  0002A10A  7677FFC8          mov     #77FFh, AR4
  0002A10E  ECE1BE            amar    *AR7, XAR3
  0002A111  4B86              || rptblocal loc_2A119  ; XREF OUT: 0x0002A119:loc_2A119
  0002A113  AA61              mov     *AR3, AR2
  0002A115  2E9A              max     AR1, AR2
  0002A117  30CA              min     AR4, AR2
loc_2A119:
  ; XREF IN: 0x0002A111(Data_Informational)
  0002A119  CA63              mov     AR2, *AR3+
loc_2A11B:
  ; XREF IN: 0x0002A0FD(Code_Near_Jump)
  0002A11B  7A80001A          mov     #-8000h << #16, AC1
  0002A11F  67B7              bcc     loc_2A130, T3 <= #0  ; XREF OUT: 0x0002A130:loc_2A130
  0002A121  7C000197          sub     #1, T3, AR1
  0002A125  529E              mov     AR1, BRC0
  0002A127  ECE1BE            amar    *AR7, XAR3
  0002A12A  4B82              || rptblocal loc_2A12E  ; XREF OUT: 0x0002A12E:loc_2A12E
  0002A12C  B063              mov     *AR3+ << #16, AC0
loc_2A12E:
  ; XREF IN: 0x0002A12A(Data_Informational)
  0002A12E  2E01              max     AC0, AC1
loc_2A130:
  ; XREF IN: 0x0002A11F(Code_Near_Jump)
  0002A130  101500            sfts    AC1, #0, AC0
  0002A133  104535            sfts    AC0, #-11, AC1
  0002A136  3C10              mov     #1, AC0
  0002A138  100510            sfts    AC0, #16
  0002A13B  2401              add     AC0, AC1
  0002A13D  BD00              mov     hi(AC1), IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A13F  043721            bcc     loc_2A163, T3 <= #0  ; XREF OUT: 0x0002A163:loc_2A163
  0002A142  2276              mov     T3, T2
  0002A144  ECE1DE            amar    *AR7, XAR5
  0002A147  EC028E            amar    IFR0, XAR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002A14A  7C000197          sub     #1, T3, AR1
  0002A14E  529E              mov     AR1, BRC0
  0002A150  0E000D            rptb    loc_2A160  ; XREF OUT: 0x0002A160:loc_2A160
  0002A153  F9A10508          mov     *AR5 << #5, AC0
  0002A157  6C024488          call    sub_24488  ; XREF OUT: 0x00024488:sub_24488
  0002A15B  A901              mov     *AR0, AR1
  0002A15D  D70059            sub     IER0, AR1, T1  ; XREF OUT: 0x00000000:MMR_IER0
loc_2A160:
  ; XREF IN: 0x0002A150(Data_Informational)
  0002A160  E7A31D            mov     rnd(hi(saturate(AC0 << T1))), *AR5+
loc_2A163:
  ; XREF IN: 0x0002A13F(Code_Near_Jump)
  0002A163  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002A165  76003858          mov     #38h, T1
  0002A169  ECE18E            amar    *AR7, XAR0
  0002A16C  42F9              sub     #0Fh, AR1
  0002A16E  147080            aadd    T3, AR0
  0002A171  3D04              || mov #0, T0
  0002A173  C9C1              mov     AR1, *AR6
  0002A175  2775              || sub T3, T1
  0002A177  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002A17B  4E02              aadd    #2, SP
  0002A17D  50F4              popboth XAR7
  0002A17F  50E4              popboth XAR6
  0002A181  50D4              popboth XAR5
  0002A183  3A76              pop     T3, T2
  0002A185  4804              ret
