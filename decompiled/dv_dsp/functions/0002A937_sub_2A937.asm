; ============================================================================
; Function: sub_2A937
; Address:  0x0002A937 - 0x0002A983 (size=76 bytes, chunks=1)
; Callers (8):
;   <- 0x00022AA3 (sub_22A89) [Code_Near_Call]
;   <- 0x00024D4C (sub_24D41) [Code_Near_Call]
;   <- 0x000251EC (sub_251BC) [Code_Near_Call]
;   <- 0x00028A2A (sub_28A00) [Code_Near_Call]
;   <- 0x00028B6B (sub_28B54) [Code_Near_Call]
;   <- 0x00028C8E (sub_28C83) [Code_Near_Call]
;   <- 0x0002A9B8 (sub_2A9B6) [Code_Near_Call]
;   <- 0x0002B42B (sub_2B420) [Code_Near_Call]
; ============================================================================

sub_2A937:
  ; XREF IN: 0x00022AA3(Code_Near_Call), 0x00024D4C(Code_Near_Call), 0x000251EC(Code_Near_Call), 0x00028A2A(Code_Near_Call), 0x00028B6B(Code_Near_Call), 0x00028C8E(Code_Near_Call), 0x0002A9B8(Code_Near_Call), 0x0002B42B(Code_Near_Call)
  0002A937  3C59              mov     #5, AR1
  0002A939  124490            cmp     T0 < AR1, TC1
  0002A93C  046440            bcc     loc_2A97F, TC1  ; XREF OUT: 0x0002A97F:loc_2A97F
  0002A93F  76007A98          mov     #7Ah, AR1
  0002A943  129440            cmp     AR1 < T0, TC1
  0002A946  3C04              mov     #0, T0
  0002A948  9EF4              xccpart !TC1
  0002A94A  047434            bcc     locret_2A981, !TC1  ; XREF OUT: 0x0002A981:locret_2A981
  0002A94D  76008098          mov     #80h, AR1
  0002A951  124490            cmp     T0 < AR1, TC1
  0002A954  046428            bcc     loc_2A97F, TC1  ; XREF OUT: 0x0002A97F:loc_2A97F
  0002A957  76009098          mov     #90h, AR1
  0002A95B  124890            cmp     T0 >= AR1, TC1
  0002A95E  3C14              mov     #1, T0
  0002A960  9EF4              xccpart !TC1
  0002A962  04741C            bcc     locret_2A981, !TC1  ; XREF OUT: 0x0002A981:locret_2A981
  0002A965  7600A098          mov     #0A0h, AR1
  0002A969  124890            cmp     T0 >= AR1, TC1
  0002A96C  3C34              mov     #3, T0
  0002A96E  9EF4              xccpart !TC1
  0002A970  67F4              bcc     locret_2A981, !TC1  ; XREF OUT: 0x0002A981:locret_2A981
  0002A972  7600A498          mov     #0A4h, AR1
  0002A976  124890            cmp     T0 >= AR1, TC1
  0002A979  3C24              mov     #2, T0
  0002A97B  9EF4              xccpart !TC1
  0002A97D  6174              bcc     locret_2A981, !TC1  ; XREF OUT: 0x0002A981:locret_2A981
loc_2A97F:
  ; XREF IN: 0x0002A93C(Code_Near_Jump), 0x0002A954(Code_Near_Jump)
  0002A97F  3C44              mov     #4, T0
locret_2A981:
  ; XREF IN: 0x0002A94A(Code_Near_Jump), 0x0002A962(Code_Near_Jump), 0x0002A970(Code_Near_Jump), 0x0002A97D(Code_Near_Jump)
  0002A981  4804              ret
