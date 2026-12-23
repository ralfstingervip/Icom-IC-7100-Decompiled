; ============================================================================
; Function: sub_2835D
; Address:  0x0002835D - 0x00028383 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0x00029147 (sub_28FF2) [Code_Near_Call]
; ============================================================================

sub_2835D:
  ; XREF IN: 0x00029147(Code_Near_Call)
  0002835D  5066              psh     T2
  0002835F  3C0C              mov     #0, AR4
  00028361  4663              bset    FRCT
  00028363  4617              bset    SMUL
  00028365  4214              sub     #1, T0
  00028367  1244C0            cmp     T0 < AR4, TC1
  0002836A  D32315            mpym    *AR1+, T1, AC1
  0002836D  6664              bcc     loc_2837B, TC1  ; XREF OUT: 0x0002837B:loc_2837B
  0002836F  524C              mov     T0, CSR
  00028371  22A6              mov     AR2, T2
  00028373  26B6              sub     AR3, T2
  00028375  4800              rpt     CSR
  00028377  87241504          mpym    *AR1+, T1, AC1
loc_2837B:
  ; XREF IN: 0x0002836D(Code_Near_Jump)
  0002837B  4662              bclr    FRCT
  0002837D  4616              bclr    SMUL
  0002837F  5062              pop     T2
  00028381  4804              ret
