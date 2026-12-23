; ============================================================================
; Function: sub_2818E
; Address:  0x0002818E - 0x000281B1 (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0x00027CE0 (sub_27C6E) [Code_Near_Call]
;   <- 0x0002A23D (sub_2A1F8) [Code_Near_Call]
; ============================================================================

sub_2818E:
  ; XREF IN: 0x00027CE0(Code_Near_Call), 0x0002A23D(Code_Near_Call)
  0002818E  043418            bcc     loc_281AB, T0 <= #0  ; XREF OUT: 0x000281AB:loc_281AB
  00028191  4763              || bset FRCT
  00028193  7C0001A4          sub     #1, T0, AR2
  00028197  4617              bset    SMUL
  00028199  52AE              mov     AR2, BRC0
  0002819B  909A              mov     XAR1, XAR2
  0002819D  D32308            sqrm    *AR1+, AC0
  000281A0  4B83              || rptblocal loc_281A5  ; XREF OUT: 0x000281A5:loc_281A5
  000281A2  D22308            sqam    *AR1+, AC0
loc_281A5:
  ; XREF IN: 0x000281A0(Data_Informational)
  000281A5  8D2413            sqrm    *AR1+, AC0
  000281A8  EB0808            || mov AC0, dbl(*AR0+)
loc_281AB:
  ; XREF IN: 0x0002818E(Code_Near_Jump)
  000281AB  4616              bclr    SMUL
  000281AD  4662              bclr    FRCT
  000281AF  4804              ret
