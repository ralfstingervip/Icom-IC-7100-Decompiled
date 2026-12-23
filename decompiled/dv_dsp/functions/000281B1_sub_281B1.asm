; ============================================================================
; Function: sub_281B1
; Address:  0x000281B1 - 0x000281D3 (size=34 bytes, chunks=1)
; Callees (1):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_281B1:
  000281B1  5066              psh     T2
  000281B3  040515            bcc     loc_281CB, T1 == #0  ; XREF OUT: 0x000281CB:loc_281CB
  000281B6  043416            bcc     loc_281CF, T0 <= #0  ; XREF OUT: 0x000281CF:loc_281CF
  000281B9  7C0001A4          sub     #1, T0, AR2
  000281BD  52AE              mov     AR2, BRC0
  000281BF  4A86              rptblocal loc_281C7  ; XREF OUT: 0x000281C7:loc_281C7
  000281C1  3456              neg     T1, T2
  000281C3  A023              mov     *AR1+, AC0
  000281C5  5C09              sfts    AC0, T2
loc_281C7:
  ; XREF IN: 0x000281BF(Data_Informational)
  000281C7  C003              mov     AC0, *AR0+
  000281C9  4A04              b       loc_281CF  ; XREF OUT: 0x000281CF:loc_281CF
loc_281CB:
  ; XREF IN: 0x000281B3(Code_Near_Jump)
  000281CB  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
loc_281CF:
  ; XREF IN: 0x000281B6(Code_Near_Jump), 0x000281C9(Code_Near_Jump)
  000281CF  5062              pop     T2
  000281D1  4804              ret
