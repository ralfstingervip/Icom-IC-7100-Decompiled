; ============================================================================
; Function: sub_E69C
; Address:  0x0000E69C - 0x0000E70B (size=111 bytes, chunks=1)
; Callers (6):
;   <- 0x0000E2BA (sub_E2A6) [Code_Near_Call]
;   <- 0x0000E2C3 (sub_E2A6) [Code_Near_Call]
;   <- 0x0000E41F (sub_E406) [Code_Near_Call]
;   <- 0x0000E428 (sub_E406) [Code_Near_Call]
;   <- 0x0000E528 (sub_E51A) [Code_Near_Call]
;   <- 0x0000E531 (sub_E51A) [Code_Near_Call]
; ============================================================================

sub_E69C:
  ; XREF IN: 0x0000E2BA(Code_Near_Call), 0x0000E2C3(Code_Near_Call), 0x0000E41F(Code_Near_Call), 0x0000E428(Code_Near_Call), 0x0000E528(Code_Near_Call), 0x0000E531(Code_Near_Call)
  0000E69C  DC51003006        btst    #0, port(#3006h), TC1
  0000E6A1  6474              bcc     loc_E6AB, !TC1  ; XREF OUT: 0x0000E6AB:loc_E6AB
loc_E6A3:
  ; XREF IN: 0x0000E6A8(Code_Near_Jump)
  0000E6A3  DC51003006        btst    #0, port(#3006h), TC1
  0000E6A8  0464F8            bcc     loc_E6A3, TC1  ; XREF OUT: 0x0000E6A3:loc_E6A3
loc_E6AB:
  ; XREF IN: 0x0000E6A1(Code_Near_Jump)
  0000E6AB  A9513004          mov     port(#3004h), AR1
  0000E6AF  7DF00009          and     #0F000h, AR1, AC0
  0000E6B3  EC0000            bset    @0, AC0
  0000E6B6  C0513004          mov     AC0, port(#3004h)
  0000E6BA  FB5105003009      mov     #500h, port(#3009h)
  0000E6C0  E6513A3005        mov     #3Ah, port(#3005h)
loc_E6C5:
  ; XREF IN: 0x0000E6CA(Code_Near_Jump)
  0000E6C5  DC51103006        btst    #1, port(#3006h), TC1
  0000E6CA  0474F8            bcc     loc_E6C5, !TC1  ; XREF OUT: 0x0000E6C5:loc_E6C5
  0000E6CD  DC51003006        btst    #0, port(#3006h), TC1
  0000E6D2  6474              bcc     loc_E6DC, !TC1  ; XREF OUT: 0x0000E6DC:loc_E6DC
loc_E6D4:
  ; XREF IN: 0x0000E6D9(Code_Near_Jump)
  0000E6D4  DC51003006        btst    #0, port(#3006h), TC1
  0000E6D9  0464F8            bcc     loc_E6D4, TC1  ; XREF OUT: 0x0000E6D4:loc_E6D4
loc_E6DC:
  ; XREF IN: 0x0000E6D2(Code_Near_Jump)
  0000E6DC  E651003008        mov     #0, port(#3008h)
  0000E6E1  E651003009        mov     #0, port(#3009h)
  0000E6E6  E651393005        mov     #39h, port(#3005h)
loc_E6EB:
  ; XREF IN: 0x0000E6F0(Code_Near_Jump)
  0000E6EB  DC51103006        btst    #1, port(#3006h), TC1
  0000E6F0  0474F8            bcc     loc_E6EB, !TC1  ; XREF OUT: 0x0000E6EB:loc_E6EB
  0000E6F3  DC51003006        btst    #0, port(#3006h), TC1
  0000E6F8  6474              bcc     loc_E702, !TC1  ; XREF OUT: 0x0000E702:loc_E702
loc_E6FA:
  ; XREF IN: 0x0000E6FF(Code_Near_Jump)
  0000E6FA  DC51003006        btst    #0, port(#3006h), TC1
  0000E6FF  0464F8            bcc     loc_E6FA, TC1  ; XREF OUT: 0x0000E6FA:loc_E6FA
loc_E702:
  ; XREF IN: 0x0000E6F8(Code_Near_Jump)
  0000E702  A9513008          mov     port(#3008h), AR1
  0000E706  18FF49            and     #0FFh, AR1, T0
  0000E709  4804              ret
