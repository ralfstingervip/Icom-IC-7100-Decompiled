; ============================================================================
; Function: sub_FFF49ECD
; Address:  0xFFF49ECD - 0xFFF49F0F (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A81 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF49ECD:
  ; XREF IN: 0xFFF49A81(Code_Near_Call)
  FFF49ECD  6040              sub     #4, sp
  FFF49ECF  C301              mov.b   r1, 4+var_4[sp]
  FFF49ED1  5B11              movu.b  r1, r1
  FFF49ED3  800A              mov.b   r2, 4+var_3[sp]
  FFF49ED5  75512F            cmp     #2Fh, r1 ; '/'
  FFF49ED8  201B              beq.b   loc_FFF49EF3  ; XREF OUT: 0xFFF49EF3:loc_FFF49EF3
  FFF49EDA  75515C            cmp     #5Ch, r1 ; '\'
  FFF49EDD  2016              beq.b   loc_FFF49EF3  ; XREF OUT: 0xFFF49EF3:loc_FFF49EF3
  FFF49EDF  755141            cmp     #41h, r1 ; 'A'
  FFF49EE2  2907              blt.b   loc_FFF49EE9  ; XREF OUT: 0xFFF49EE9:loc_FFF49EE9
  FFF49EE4  75515A            cmp     #5Ah, r1 ; 'Z'
  FFF49EE7  2B0C              ble.b   loc_FFF49EF3  ; XREF OUT: 0xFFF49EF3:loc_FFF49EF3
loc_FFF49EE9:
  ; XREF IN: 0xFFF49EE2(Code_Near_Jump)
  FFF49EE9  755130            cmp     #30h, r1 ; '0'
  FFF49EEC  2916              blt.b   loc_FFF49F02  ; XREF OUT: 0xFFF49F02:loc_FFF49F02
  FFF49EEE  755139            cmp     #39h, r1 ; '9'
  FFF49EF1  2A11              bgt.b   loc_FFF49F02  ; XREF OUT: 0xFFF49F02:loc_FFF49F02
loc_FFF49EF3:
  ; XREF IN: 0xFFF49ED8(Code_Near_Jump), 0xFFF49EDD(Code_Near_Jump), 0xFFF49EE7(Code_Near_Jump)
  FFF49EF3  5B25              movu.b  r2, r5
  FFF49EF5  755521            cmp     #21h, r5 ; '!'
  FFF49EF8  290A              blt.b   loc_FFF49F02  ; XREF OUT: 0xFFF49F02:loc_FFF49F02
  FFF49EFA  75557E            cmp     #7Eh, r5 ; '~'
  FFF49EFD  2A05              bgt.b   loc_FFF49F02  ; XREF OUT: 0xFFF49F02:loc_FFF49F02
  FFF49EFF  D003              mov.w   4+var_4[sp], [r3]
  FFF49F01  0A                bra.s   loc_FFF49F0B  ; XREF OUT: 0xFFF49F0B:loc_FFF49F0B
loc_FFF49F02:
  ; XREF IN: 0xFFF49EEC(Code_Near_Jump), 0xFFF49EF1(Code_Near_Jump), 0xFFF49EF8(Code_Near_Jump), 0xFFF49EFD(Code_Near_Jump)
  FFF49F02  EF31              mov.l   r3, r1
  FFF49F04  6623              mov.l   #2, r3
  FFF49F06  7542FF            mov.l   #-1, r2
  FFF49F09  7F88              sstr.b
loc_FFF49F0B:
  ; XREF IN: 0xFFF49F01(Code_Near_Jump)
  FFF49F0B  6601              mov.l   #0, r1
  FFF49F0D  6701              rtsd    #1
