; ============================================================================
; Function: sub_21BC1
; Address:  0x00021BC1 - 0x00021CA8 (size=231 bytes, chunks=1)
; Callers (1):
;   <- 0x00021CD1 (sub_21CA8) [Code_Near_Call]
; Callees (3):
;   -> 0x00029D9B (sub_29D9B) [Code_Near_Call]
;   -> 0x00029D3B (sub_29D3B) [Code_Near_Call]
;   -> 0x00025629 (sub_25629) [Code_Near_Call]
; ============================================================================

sub_21BC1:
  ; XREF IN: 0x00021CD1(Code_Near_Call)
  00021BC1  3876              psh     T3, T2
  00021BC3  50D5              pshboth XAR5
  00021BC5  50E5              pshboth XAR6
  00021BC7  50F5              pshboth XAR7
  00021BC9  4EFA              aadd    #-6, SP
  00021BCB  EC31BE020000      amar    *(#word_40000), XAR3  ; XREF OUT: 0x00040000:word_40000
  00021BD1  90B0              mov     XAR3, AC0
  00021BD3  EC01DE            amar    *AR0, XAR5
  00021BD6  EC019E            amar    *AR0, XAR1
  00021BD9  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021BDC  2347              || mov T0, T3
  00021BDE  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00021BE1  235E              || mov T1, AR6
  00021BE3  6C029D9B          call    sub_29D9B  ; XREF OUT: 0x00029D9B:sub_29D9B
  00021BE7  2240              mov     T0, AC0
  00021BE9  3E14              mov     #-1, T0
  00021BEB  9E80              xccpart AC0 == #0
  00021BED  6D0000AB          bcc     loc_21C9C, AC0 == #0  ; XREF OUT: 0x00021C9C:loc_21C9C
  00021BF1  7C00075E          sub     #7, AR6, T1
  00021BF5  2370              || mov T3, AC0
  00021BF7  10450D            sfts    AC0, #13, AC1
  00021BFA  10430E            add     AC0 << #14, AC1
  00021BFD  5C15              sfts    AC1, T1, AC0
  00021BFF  ED0004            sub     AC0, dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00021C02  440A              mov     hi(AC0), AR2
  00021C04  22A9              mov     AR2, AR1
  00021C06  5090              sftl    AR1, #1
  00021C08  ECA18E            amar    *AR5, XAR0
  00021C0B  76008048          mov     #80h, T0
  00021C0F  234F              || mov T0, AR7
  00021C11  8E0686            mov     #0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021C14  100090            || aadd AR1, AR0
  00021C17  EC069E            amar    ST1_55, XAR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021C1A  27A4              || sub AR2, T0
  00021C1C  6C029D3B          call    sub_29D3B  ; XREF OUT: 0x00029D3B:sub_29D3B
  00021C20  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021C22  D70659            sub     ST1_55, AR1, T1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021C25  52F0              mov     AR7, hi(AC0)
  00021C27  5C05              sfts    AC0, T1
  00021C29  7AE8BA1A          mov     #-1746h << #16, AC1
  00021C2D  2346              || mov T0, T2
  00021C2F  105700            sftl    AC1, #0
  00021C32  561A              mas     T2, AC1, AC0
  00021C34  3E14              mov     #-1, T0
  00021C36  9EB0              xccpart AC0 <= #0
  00021C38  043061            bcc     loc_21C9C, AC0 <= #0  ; XREF OUT: 0x00021C9C:loc_21C9C
  00021C3B  7C00085E          sub     #8, AR6, T1
  00021C3F  2370              || mov T3, AC0
  00021C41  5270              mov     T3, hi(AC0)
  00021C43  5C45              sfts    AC0, T1, AC1
  00021C45  7A000140          add     #1 << #16, AC1, AC0
  00021C49  4409              mov     hi(AC0), AR1
  00021C4B  229A              mov     AR1, AR2
  00021C4D  50A0              sftl    AR2, #1
  00021C4F  76008048          mov     #80h, T0
  00021C53  2694              sub     AR1, T0
  00021C55  ECA18E            amar    *AR5, XAR0
  00021C58  EC089E            amar    ST3_55, XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021C5B  8E0886            mov     #0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021C5E  1000A0            || aadd AR2, AR0
  00021C61  6C029D3B          call    sub_29D3B  ; XREF OUT: 0x00029D3B:sub_29D3B
  00021C65  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021C67  D70859            sub     ST3_55, AR1, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021C6A  5260              mov     T2, hi(AC0)
  00021C6C  234F              || mov T0, AR7
  00021C6E  76199858          mov     #1998h, T1
  00021C72  5D05              || sfts AC0, T1
  00021C74  52F1              mov     AR7, hi(AC1)
  00021C76  5616              mas     T1, AC1, AC0
  00021C78  3E14              mov     #-1, T0
  00021C7A  9EB0              xccpart AC0 <= #0
  00021C7C  04301D            bcc     loc_21C9C, AC0 <= #0  ; XREF OUT: 0x00021C9C:loc_21C9C
  00021C7F  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021C82  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00021C85  22E5              mov     AR6, T1
  00021C87  2370              || mov T3, AC0
  00021C89  ECA19E            amar    *AR5, XAR1
  00021C8C  2374              || mov T3, T0
  00021C8E  6C029D9B          call    sub_29D9B  ; XREF OUT: 0x00029D9B:sub_29D9B
  00021C92  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021C94  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021C96  23F8              || mov AR7, AR0
  00021C98  6C025629          call    sub_25629  ; XREF OUT: 0x00025629:sub_25629
loc_21C9C:
  ; XREF IN: 0x00021BED(Code_Near_Jump), 0x00021C38(Code_Near_Jump), 0x00021C7C(Code_Near_Jump)
  00021C9C  4E06              aadd    #6, SP
  00021C9E  50F4              popboth XAR7
  00021CA0  50E4              popboth XAR6
  00021CA2  50D4              popboth XAR5
  00021CA4  3A76              pop     T3, T2
  00021CA6  4804              ret
