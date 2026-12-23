; ============================================================================
; Function: sub_16A5A
; Address:  0x00016A5A - 0x00016A9A (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x00016C24 (sub_16C1E) [Code_Near_Call]
; Callees (1):
;   -> 0x000169AA (sub_169AA) [Code_Near_Call]
; ============================================================================

sub_16A5A:
  ; XREF IN: 0x00016C24(Code_Near_Call)
  00016A5A  5066              psh     T2
  00016A5C  5076              psh     T3
  00016A5E  4EFF              aadd    #-1, SP
  00016A60  EC31CE004A33      amar    *(#word_9466), XAR4  ; XREF OUT: 0x00009466:word_9466
  00016A66  EC31BE004A37      amar    *(#word_946E), XAR3  ; XREF OUT: 0x0000946E:word_946E
  00016A6C  3C05              mov     #0, T1
  00016A6E  3C46              mov     #4, T2
  00016A70  76013A78          mov     #13Ah, T3
loc_16A74:
  ; XREF IN: 0x00016A8F(Code_Near_Jump)
  00016A74  7B000245          add     #2, T1, T0
  00016A78  08FF2F            call    sub_169AA  ; XREF OUT: 0x000169AA:sub_169AA
  00016A7B  C483              mov     T0, *AR4+
  00016A7D  127440            cmp     T3 < T0, TC1
  00016A80  21                || nop
  00016A81  3C09              mov     #0, AR1
  00016A83  3C19              mov     #1, AR1
  00016A85  9EE4              xccpart TC1
  00016A87  C963              mov     AR1, *AR3+
  00016A89  4015              add     #1, T1
  00016A8B  125460            cmp     T1 < T2, TC1
  00016A8E  21                || nop
  00016A8F  0464E2            bcc     loc_16A74, TC1  ; XREF OUT: 0x00016A74:loc_16A74
  00016A92  4E01              aadd    #1, SP
  00016A94  5072              pop     T3
  00016A96  5062              pop     T2
  00016A98  4804              ret
