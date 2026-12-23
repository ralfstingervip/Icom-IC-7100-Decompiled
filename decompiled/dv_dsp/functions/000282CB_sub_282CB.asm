; ============================================================================
; Function: sub_282CB
; Address:  0x000282CB - 0x000282FB (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0x00021429 (sub_213DB) [Code_Near_Call]
; ============================================================================

sub_282CB:
  ; XREF IN: 0x00021429(Code_Near_Call)
  000282CB  3C29              mov     #2, AR1
  000282CD  ED0108            mov     dbl(*AR0), AC0
  000282D0  134490            || cmp T0 < AR1, TC1
  000282D3  3C0A              mov     #0, AR2
  000282D5  04641F            bcc     loc_282F7, TC1  ; XREF OUT: 0x000282F7:loc_282F7
  000282D8  7C0002B4          sub     #2, T0, AR3
  000282DC  52BE              mov     AR3, BRC0
  000282DE  4028              add     #2, AR0
  000282E0  3C19              mov     #1, AR1
  000282E2  4A91              rptblocal loc_282F5  ; XREF OUT: 0x000282F5:loc_282F5
  000282E4  ED0118            mov     dbl(*AR0), AC1
  000282E7  120810            cmp     AC0 >= AC1, TC1
  000282EA  ED0108            mov     dbl(*AR0), AC0
  000282ED  9EF4              xccpart !TC1
  000282EF  4028              add     #2, AR0
  000282F1  229A              mov     AR1, AR2
  000282F3  9EF4              xccpart !TC1
loc_282F5:
  ; XREF IN: 0x000282E2(Data_Informational)
  000282F5  4019              add     #1, AR1
loc_282F7:
  ; XREF IN: 0x000282D5(Code_Near_Jump)
  000282F7  22A4              mov     AR2, T0
  000282F9  4804              ret
