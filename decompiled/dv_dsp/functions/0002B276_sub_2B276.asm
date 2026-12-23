; ============================================================================
; Function: sub_2B276
; Address:  0x0002B276 - 0x0002B303 (size=141 bytes, chunks=1)
; Callers (2):
;   <- 0x00027865 (sub_27841) [Code_Near_Call]
;   <- 0x000278A5 (sub_27841) [Code_Near_Call]
; Callees (1):
;   -> 0x000281F5 (sub_281F5) [Code_Near_Call]
; ============================================================================

sub_2B276:
  ; XREF IN: 0x00027865(Code_Near_Call), 0x000278A5(Code_Near_Call)
  0002B276  3876              psh     T3, T2
  0002B278  50D5              pshboth XAR5
  0002B27A  50E5              pshboth XAR6
  0002B27C  4EC5              aadd    #-3Bh, SP
  0002B27E  908B              mov     XAR0, XAR3
  0002B280  2256              mov     T1, T2
  0002B282  2247              mov     T0, T3
  0002B284  EB7085            mov     XAR0, dbl(TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  0002B287  136470            || cmp T2 < T3, TC1
  0002B28A  2276              mov     T3, T2
  0002B28C  9EF4              xccpart !TC1
  0002B28E  A961              mov     *AR3, AR1
  0002B290  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002B292  3D29              || mov #2, AR1
  0002B294  126490            cmp     T2 < AR1, TC1
  0002B297  046410            bcc     loc_2B2AA, TC1  ; XREF OUT: 0x0002B2AA:loc_2B2AA
  0002B29A  EC028E            amar    IFR0, XAR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002B29D  EC739E            amar    *AR3(short(#1)), XAR1
  0002B2A0  7C000146          sub     #1, T2, T0
  0002B2A4  6C0281F5          call    sub_281F5  ; XREF OUT: 0x000281F5:sub_281F5
  0002B2A8  3D15              || mov #1, T1
loc_2B2AA:
  ; XREF IN: 0x0002B297(Code_Near_Jump)
  0002B2AA  2274              mov     T3, T0
  0002B2AC  EC31BE00CAA0      amar    *(#word_19540), XAR3  ; XREF OUT: 0x00019540:word_19540
  0002B2B2  AD6B              mov     *AR3(T0), AR5
  0002B2B4  22D9              mov     AR5, AR1
  0002B2B6  4449              sfts    AR1, #-1
  0002B2B8  2290              mov     AR1, AC0
  0002B2BA  043738            bcc     loc_2B2F5, T3 <= #0  ; XREF OUT: 0x0002B2F5:loc_2B2F5
  0002B2BD  7C000197          sub     #1, T3, AR1
  0002B2C1  529E              mov     AR1, BRC0
  0002B2C3  ED70BF            mov     dbl(TRN1), XAR3  ; XREF OUT: 0x00000070:MMR_TRN1
  0002B2C6  4617              bset    SMUL
  0002B2C8  7C000196          sub     #1, T2, AR1
  0002B2CC  4AA0              rptblocal loc_2B2F0  ; XREF OUT: 0x0002B2F0:loc_2B2F0
  0002B2CE  4763              || bset FRCT
  0002B2D0  529D              mov     AR1, BRC1
  0002B2D2  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002B2D5  2722              || sub AC2
  0002B2D7  EC31CE00C65A      amar    *(#word_18CB4), XAR4  ; XREF OUT: 0x00018CB4:word_18CB4
  0002B2DD  76004018          mov     #40h, AC1
  0002B2E1  4B89              || rptblocal loc_2B2EC  ; XREF OUT: 0x0002B2EC:loc_2B2EC
  0002B2E3  10D539            sfts    AC1, #-7, AC3
  0002B2E6  7D01FF43          and     #1FFh, AC3, T0
  0002B2EA  2501              || add AC0, AC1
loc_2B2EC:
  ; XREF IN: 0x0002B2E1(Data_Informational)
  0002B2EC  86467A20          macm    *AR2+, *AR4(T0), AC2
loc_2B2F0:
  ; XREF IN: 0x0002B2CC(Data_Informational)
  0002B2F0  E86385            mov     rnd(hi(saturate(AC2))), *AR3+
  0002B2F3  25D0              || add AR5, AC0
loc_2B2F5:
  ; XREF IN: 0x0002B2BA(Code_Near_Jump)
  0002B2F5  4616              bclr    SMUL
  0002B2F7  4662              bclr    FRCT
  0002B2F9  4E3B              aadd    #3Bh, SP
  0002B2FB  50E4              popboth XAR6
  0002B2FD  50D4              popboth XAR5
  0002B2FF  3A76              pop     T3, T2
  0002B301  4804              ret
