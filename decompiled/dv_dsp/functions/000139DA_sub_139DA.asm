; ============================================================================
; Function: sub_139DA
; Address:  0x000139DA - 0x00013A3D (size=99 bytes, chunks=1)
; Callers (2):
;   <- 0x00015C36 (sub_15A70) [Code_Near_Call]
;   <- 0x00015C7B (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00011C2A (sub_11C2A) [Code_Near_Call]
; ============================================================================

sub_139DA:
  ; XREF IN: 0x00015C36(Code_Near_Call), 0x00015C7B(Code_Near_Call)
  000139DA  5066              psh     T2
  000139DC  5076              psh     T3
  000139DE  50D5              pshboth XAR5
  000139E0  20                nop
  000139E1  2246              mov     T0, T2
  000139E3  2257              mov     T1, T3
  000139E5  EC31DE003F02      amar    *(#word_7E04), XAR5  ; XREF OUT: 0x00007E04:word_7E04
  000139EB  ECA18E            amar    *AR5, XAR0
  000139EE  DC0D20066F        btst    #2, *AR0(#66Fh), TC1
  000139F3  04643F            bcc     loc_13A35, TC1  ; XREF OUT: 0x00013A35:loc_13A35
  000139F6  141684            aadd    #16h, AR0
  000139F9  6C011C2A          call    sub_11C2A  ; XREF OUT: 0x00011C2A:sub_11C2A
  000139FD  E6AD00003F        mov     #0, *AR5(#3Fh)
  00013A02  ECA1BE            amar    *AR5, XAR3
  00013A05  143FB4            aadd    #3Fh, AR3
  00013A08  A961              mov     *AR3, AR1
  00013A0A  7DFFF5A9          and     #0FFF5h, AR1, AR2
  00013A0E  A9A1              mov     *AR5, AR1
  00013A10  180299            and     #2, AR1, AR1
  00013A13  2AA9              or      AR2, AR1
  00013A15  190106            || and #1, T2, AC0
  00013A18  100503            sfts    AC0, #3
  00013A1B  2A90              or      AR1, AC0
  00013A1D  C061              mov     AC0, *AR3
  00013A1F  76006598          mov     #65h, AR1
  00013A23  127C90            cmp     T3 != AR1, TC1
  00013A26  21                || nop
  00013A27  1A1090            or      #10h, AC0, AR1
  00013A2A  C961              mov     AR1, *AR3
  00013A2C  9E74              || xcc !TC1
  00013A2E  F5310004004570    or      #4, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
loc_13A35:
  ; XREF IN: 0x000139F3(Code_Near_Jump)
  00013A35  50D4              popboth XAR5
  00013A37  5072              pop     T3
  00013A39  5062              pop     T2
  00013A3B  4804              ret
