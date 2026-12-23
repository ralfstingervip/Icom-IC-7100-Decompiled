; ============================================================================
; Function: sub_25A08
; Address:  0x00025A08 - 0x00025A46 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x00025BE7 (sub_25B96) [Code_Near_Call]
; ============================================================================

sub_25A08:
  ; XREF IN: 0x00025BE7(Code_Near_Call)
  00025A08  76002098          mov     #20h, AR1
  00025A0C  124090            cmp     T0 == AR1, TC1
  00025A0F  67E4              bcc     loc_25A20, TC1  ; XREF OUT: 0x00025A20:loc_25A20
  00025A11  76008098          mov     #80h, AR1
  00025A15  124090            cmp     T0 == AR1, TC1
  00025A18  EC31AE00C9DE      amar    *(#word_193BC), XAR2  ; XREF OUT: 0x000193BC:word_193BC
  00025A1E  4A06              b       loc_25A26  ; XREF OUT: 0x00025A26:loc_25A26
loc_25A20:
  ; XREF IN: 0x00025A0F(Code_Near_Jump)
  00025A20  EC31AE00C9C5      amar    *(#word_1938A), XAR2  ; XREF OUT: 0x0001938A:word_1938A
loc_25A26:
  ; XREF IN: 0x00025A1E(Code_Near_Jump)
  00025A26  A943              mov     *AR2+, AR1
  00025A28  908B              mov     XAR0, XAR3
  00025A2A  4219              sub     #1, AR1
  00025A2C  529E              mov     AR1, BRC0
  00025A2E  D64388            add     *AR2+, AR0
  00025A31  4A89              rptblocal loc_25A3E  ; XREF OUT: 0x00025A3E:loc_25A3E
  00025A33  5F80              || nop_16
  00025A35  D643BB            add     *AR2+, AR3
  00025A38  ED0108            mov     dbl(*AR0), AC0
  00025A3B  806000            mov     dbl(*AR3), dbl(*AR0)
loc_25A3E:
  ; XREF IN: 0x00025A31(Data_Informational)
  00025A3E  8D4586            add     *AR2+, AR0
  00025A41  EB8808            || mov AC0, dbl(*AR3)
  00025A44  4804              ret
