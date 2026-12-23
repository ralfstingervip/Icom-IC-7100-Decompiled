; ============================================================================
; Function: sub_14515
; Address:  0x00014515 - 0x0001457D (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D63 (sub_14CF8) [Code_Near_Call]
; Callees (1):
;   -> 0x0001208E (sub_1208E) [Code_Near_Call]
; ============================================================================

sub_14515:
  ; XREF IN: 0x00014D63(Code_Near_Call)
  00014515  5066              psh     T2
  00014517  5076              psh     T3
  00014519  4EFF              aadd    #-1, SP
  0001451B  A631002C07        mov     *(#word_580E), T2  ; XREF OUT: 0x0000580E:word_580E
  00014520  7DFFFF06          and     #0FFFFh, T2, AC0
  00014524  A931002C09        mov     *(#word_5812), AR1  ; XREF OUT: 0x00005812:word_5812
  00014529  104505            sfts    AC0, #5, AC1
  0001452C  104307            add     AC0 << #7, AC1
  0001452F  7DFFFF09          and     #0FFFFh, AR1, AC0
  00014533  7A00000A          mov     #0 << #16, AC0
  00014537  2501              || add AC0, AC1
  00014539  7E298600          or      #2986h, AC0, AC0
  0001453D  2410              add     AC1, AC0
  0001453F  900B              mov     AC0, XAR3
  00014541  7B000179          add     #1, AR1, T3
  00014545  A461              mov     *AR3, T0
  00014547  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  0001454C  6209              bcc     loc_14552, AR1 == #0  ; XREF OUT: 0x00014552:loc_14552
  0001454E  6C01208E          call    sub_1208E  ; XREF OUT: 0x0001208E:sub_1208E
loc_14552:
  ; XREF IN: 0x0001454C(Code_Near_Jump)
  00014552  7600A098          mov     #0A0h, AR1
  00014556  127494            cmpu    T3 < AR1, TC1
  00014559  21                || nop
  0001455A  046413            bcc     loc_14570, TC1  ; XREF OUT: 0x00014570:loc_14570
  0001455D  3C49              mov     #4, AR1
  0001455F  4016              add     #1, T2
  00014561  126494            cmpu    T2 < AR1, TC1
  00014564  21                || nop
  00014565  3C06              mov     #0, T2
  00014567  9EF4              xccpart !TC1
  00014569  C631002C07        mov     T2, *(#word_580E)  ; XREF OUT: 0x0000580E:word_580E
  0001456E  3C07              mov     #0, T3
loc_14570:
  ; XREF IN: 0x0001455A(Code_Near_Jump)
  00014570  C731002C09        mov     T3, *(#word_5812)  ; XREF OUT: 0x00005812:word_5812
  00014575  4E01              aadd    #1, SP
  00014577  5072              pop     T3
  00014579  5062              pop     T2
  0001457B  4804              ret
