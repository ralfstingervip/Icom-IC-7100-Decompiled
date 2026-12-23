; ============================================================================
; Function: sub_144ED
; Address:  0x000144ED - 0x00014515 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0x00015A68 (sub_15A36) [Code_Near_Call]
;   <- 0x00015CB5 (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00013906 (sub_13906) [Code_Near_Call]
; ============================================================================

sub_144ED:
  ; XREF IN: 0x00015A68(Code_Near_Call), 0x00015CB5(Code_Near_Call)
  000144ED  4EFF              aadd    #-1, SP
  000144EF  20                nop
  000144F0  20                nop
  000144F1  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  000144F6  9609              xcc     AR1 == #0
  000144F8  E63100002DF8      mov     #0, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
  000144FE  A931004A25        mov     *(#word_944A), AR1  ; XREF OUT: 0x0000944A:word_944A
  00014503  6609              bcc     loc_14511, AR1 == #0  ; XREF OUT: 0x00014511:loc_14511
  00014505  E63100002C0C      mov     #0, *(#word_5818)  ; XREF OUT: 0x00005818:word_5818
  0001450B  3C04              mov     #0, T0
  0001450D  6C013906          call    sub_13906  ; XREF OUT: 0x00013906:sub_13906
loc_14511:
  ; XREF IN: 0x00014503(Code_Near_Jump)
  00014511  4E01              aadd    #1, SP
  00014513  4804              ret
