; ============================================================================
; Function: sub_145A7
; Address:  0x000145A7 - 0x000145EF (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0x000156E4 (sub_156C5) [Code_Near_Call]
; ============================================================================

sub_145A7:
  ; XREF IN: 0x000156E4(Code_Near_Call)
  000145A7  F0310001002C0A    cmp     *(#word_5814) == #1, TC1  ; XREF OUT: 0x00005814:word_5814
  000145AE  04743A            bcc     loc_145EB, !TC1  ; XREF OUT: 0x000145EB:loc_145EB
  000145B1  A931002C06        mov     *(#word_580C), AR1  ; XREF OUT: 0x0000580C:word_580C
  000145B6  AA31002C07        mov     *(#word_580E), AR2  ; XREF OUT: 0x0000580E:word_580E
  000145BB  3C04              mov     #0, T0
  000145BD  12A494            cmpu    AR2 < AR1, TC1
  000145C0  21                || nop
  000145C1  046419            bcc     loc_145DD, TC1  ; XREF OUT: 0x000145DD:loc_145DD
  000145C4  1294A4            cmpu    AR1 < AR2, TC1
  000145C7  21                || nop
  000145C8  3C14              mov     #1, T0
  000145CA  9EF4              xccpart !TC1
  000145CC  04741E            bcc     locret_145ED, !TC1  ; XREF OUT: 0x000145ED:locret_145ED
  000145CF  3C3A              mov     #3, AR2
  000145D1  27A9              || sub AR2, AR1
  000145D3  4049              add     #4, AR1
  000145D5  1294A4            cmpu    AR1 < AR2, TC1
  000145D8  21                || nop
  000145D9  6664              bcc     loc_145E7, TC1  ; XREF OUT: 0x000145E7:loc_145E7
  000145DB  4A10              b       locret_145ED  ; XREF OUT: 0x000145ED:locret_145ED
loc_145DD:
  ; XREF IN: 0x000145C1(Code_Near_Jump)
  000145DD  26A9              sub     AR2, AR1
  000145DF  3C3A              mov     #3, AR2
  000145E1  1298A4            cmpu    AR1 >= AR2, TC1
  000145E4  21                || nop
  000145E5  6364              bcc     locret_145ED, TC1  ; XREF OUT: 0x000145ED:locret_145ED
loc_145E7:
  ; XREF IN: 0x000145D9(Code_Near_Jump)
  000145E7  3C14              mov     #1, T0
  000145E9  4A02              b       locret_145ED  ; XREF OUT: 0x000145ED:locret_145ED
loc_145EB:
  ; XREF IN: 0x000145AE(Code_Near_Jump)
  000145EB  3C14              mov     #1, T0
locret_145ED:
  ; XREF IN: 0x000145CC(Code_Near_Jump), 0x000145DB(Code_Near_Jump), 0x000145E5(Code_Near_Jump), 0x000145E9(Code_Near_Jump)
  000145ED  4804              ret
