; ============================================================================
; Function: sub_156C5
; Address:  0x000156C5 - 0x00015705 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x0001635B (sub_16355) [Code_Near_Call]
; Callees (6):
;   -> 0x000126B5 (sub_126B5) [Code_Near_Call]
;   -> 0x000145A7 (sub_145A7) [Code_Near_Call]
;   -> 0x000125E0 (sub_125E0) [Code_Near_Call]
;   -> 0x000140B2 (sub_140B2) [Code_Near_Call]
;   -> 0x00013EEE (sub_13EEE) [Code_Near_Call]
;   -> 0x00012646 (sub_12646) [Code_Near_Call]
; ============================================================================

sub_156C5:
  ; XREF IN: 0x0001635B(Code_Near_Call)
  000156C5  4EFF              aadd    #-1, SP
  000156C7  A931004A21        mov     *(#word_9442), AR1  ; XREF OUT: 0x00009442:word_9442
  000156CC  6389              bcc     loc_156D5, AR1 == #0  ; XREF OUT: 0x000156D5:loc_156D5
  000156CE  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  000156D3  6409              bcc     loc_156DD, AR1 == #0  ; XREF OUT: 0x000156DD:loc_156DD
loc_156D5:
  ; XREF IN: 0x000156CC(Code_Near_Jump)
  000156D5  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  000156DA  040924            bcc     loc_15701, AR1 == #0  ; XREF OUT: 0x00015701:loc_15701
loc_156DD:
  ; XREF IN: 0x000156D3(Code_Near_Jump)
  000156DD  6C0126B5          call    sub_126B5  ; XREF OUT: 0x000126B5:sub_126B5
  000156E1  040419            bcc     loc_156FD, T0 == #0  ; XREF OUT: 0x000156FD:loc_156FD
  000156E4  6C0145A7          call    sub_145A7  ; XREF OUT: 0x000145A7:sub_145A7
  000156E8  040412            bcc     loc_156FD, T0 == #0  ; XREF OUT: 0x000156FD:loc_156FD
  000156EB  6C0125E0          call    sub_125E0  ; XREF OUT: 0x000125E0:sub_125E0
  000156EF  6C0140B2          call    sub_140B2  ; XREF OUT: 0x000140B2:sub_140B2
  000156F3  EC318E0049EE      amar    *(#word_93DC), XAR0  ; XREF OUT: 0x000093DC:word_93DC
  000156F9  6C013EEE          call    sub_13EEE  ; XREF OUT: 0x00013EEE:sub_13EEE
loc_156FD:
  ; XREF IN: 0x000156E1(Code_Near_Jump), 0x000156E8(Code_Near_Jump)
  000156FD  6C012646          call    sub_12646  ; XREF OUT: 0x00012646:sub_12646
loc_15701:
  ; XREF IN: 0x000156DA(Code_Near_Jump)
  00015701  4E01              aadd    #1, SP
  00015703  4804              ret
