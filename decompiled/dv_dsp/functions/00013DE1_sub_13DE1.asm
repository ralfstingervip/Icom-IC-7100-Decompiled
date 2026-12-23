; ============================================================================
; Function: sub_13DE1
; Address:  0x00013DE1 - 0x00013E46 (size=101 bytes, chunks=1)
; Callers (1):
;   <- 0x0001400A (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x00013906 (sub_13906) [Code_Near_Call]
; ============================================================================

sub_13DE1:
  ; XREF IN: 0x0001400A(Code_Near_Call)
  00013DE1  4EFF              aadd    #-1, SP
  00013DE3  2240              mov     T0, AC0
  00013DE5  A931002C0C        mov     *(#word_5818), AR1  ; XREF OUT: 0x00005818:word_5818
  00013DEA  5091              sftl    AR1, #-1
  00013DEC  76FFFEA0          bfxtr   #0FFFEh, AC0, AR2
  00013DF0  249A              add     AR1, AR2
  00013DF2  CA31002C0C        mov     AR2, *(#word_5818)  ; XREF OUT: 0x00005818:word_5818
  00013DF7  7603E7A8          mov     #3E7h, AR2
  00013DFB  A931002C0C        mov     *(#word_5818), AR1  ; XREF OUT: 0x00005818:word_5818
  00013E00  12A894            cmpu    AR2 >= AR1, TC1
  00013E03  21                || nop
  00013E04  9674              xcc     !TC1
  00013E06  FB3103E7002C0C    mov     #3E7h, *(#word_5818)  ; XREF OUT: 0x00005818:word_5818
  00013E0D  76001CA8          mov     #1Ch, AR2
  00013E11  A931002C0B        mov     *(#word_5816), AR1  ; XREF OUT: 0x00005816:word_5816
  00013E16  1294A4            cmpu    AR1 < AR2, TC1
  00013E19  21                || nop
  00013E1A  04641E            bcc     loc_13E3B, TC1  ; XREF OUT: 0x00013E3B:loc_13E3B
  00013E1D  E63100002C0B      mov     #0, *(#word_5816)  ; XREF OUT: 0x00005816:word_5816
  00013E23  A931004A25        mov     *(#word_944A), AR1  ; XREF OUT: 0x0000944A:word_944A
  00013E28  6489              bcc     loc_13E33, AR1 == #0  ; XREF OUT: 0x00013E33:loc_13E33
  00013E2A  A431002C0C        mov     *(#word_5818), T0  ; XREF OUT: 0x00005818:word_5818
  00013E2F  6C013906          call    sub_13906  ; XREF OUT: 0x00013906:sub_13906
loc_13E33:
  ; XREF IN: 0x00013E28(Code_Near_Jump)
  00013E33  E63100002C0C      mov     #0, *(#word_5818)  ; XREF OUT: 0x00005818:word_5818
  00013E39  4A07              b       loc_13E42  ; XREF OUT: 0x00013E42:loc_13E42
loc_13E3B:
  ; XREF IN: 0x00013E1A(Code_Near_Jump)
  00013E3B  F7310001002C0B    add     #1, *(#word_5816)  ; XREF OUT: 0x00005816:word_5816
loc_13E42:
  ; XREF IN: 0x00013E39(Code_Near_Jump)
  00013E42  4E01              aadd    #1, SP
  00013E44  4804              ret
