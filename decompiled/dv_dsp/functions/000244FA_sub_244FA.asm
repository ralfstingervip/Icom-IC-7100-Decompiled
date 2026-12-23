; ============================================================================
; Function: sub_244FA
; Address:  0x000244FA - 0x00024538 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x000218FF (sub_218BF) [Code_Near_Call]
; ============================================================================

sub_244FA:
  ; XREF IN: 0x000218FF(Code_Near_Call)
  000244FA  4EFF              aadd    #-1, SP
  000244FC  2242              mov     T0, AC2
  000244FE  2201              mov     AC0, AC1
  00024500  2C21              xor     AC2, AC1
  00024502  3222              abs     AC2
  00024504  3200              abs     AC0
  00024506  C200              mov     AC2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024508  130420            || cmp AC0 < AC2, TC1
  0002450B  046418            bcc     loc_24526, TC1  ; XREF OUT: 0x00024526:loc_24526
  0002450E  4404              mov     hi(AC0), T0
  00024510  124820            cmp     T0 >= AC2, TC1
  00024513  046416            bcc     loc_2452C, TC1  ; XREF OUT: 0x0002452C:loc_2452C
  00024516  10053F            sfts    AC0, #-1
  00024519  4C0F              rpt     #0Fh
  0002451B  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002451E  3400              neg     AC0
  00024520  9EA1              xccpart AC1 < #0
  00024522  4E01              aadd    #1, SP
  00024524  4804              ret
loc_24526:
  ; XREF IN: 0x0002450B(Code_Near_Jump)
  00024526  3C00              mov     #0, AC0
  00024528  4E01              aadd    #1, SP
  0002452A  4804              ret
loc_2452C:
  ; XREF IN: 0x00024513(Code_Near_Jump)
  0002452C  767FFF08          mov     #7FFFh, AC0
  00024530  3400              neg     AC0
  00024532  9EA1              xccpart AC1 < #0
  00024534  4E01              aadd    #1, SP
  00024536  4804              ret
