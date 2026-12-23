; ============================================================================
; Function: sub_E7E9
; Address:  0x0000E7E9 - 0x0000E828 (size=63 bytes, chunks=1)
; Callers (3):
;   <- 0x0000E2B6 (sub_E2A6) [Code_Near_Call]
;   <- 0x0000E414 (sub_E406) [Code_Near_Call]
;   <- 0x0000E51E (sub_E51A) [Code_Near_Call]
; ============================================================================

sub_E7E9:
  ; XREF IN: 0x0000E2B6(Code_Near_Call), 0x0000E414(Code_Near_Call), 0x0000E51E(Code_Near_Call)
  0000E7E9  DC51003006        btst    #0, port(#3006h), TC1
  0000E7EE  6474              bcc     loc_E7F8, !TC1  ; XREF OUT: 0x0000E7F8:loc_E7F8
loc_E7F0:
  ; XREF IN: 0x0000E7F5(Code_Near_Jump)
  0000E7F0  DC51003006        btst    #0, port(#3006h), TC1
  0000E7F5  0464F8            bcc     loc_E7F0, TC1  ; XREF OUT: 0x0000E7F0:loc_E7F0
loc_E7F8:
  ; XREF IN: 0x0000E7EE(Code_Near_Jump)
  0000E7F8  A9513004          mov     port(#3004h), AR1
  0000E7FC  7DF00009          and     #0F000h, AR1, AC0
  0000E800  C0513004          mov     AC0, port(#3004h)
  0000E804  FB5106003009      mov     #600h, port(#3009h)
  0000E80A  E6513A3005        mov     #3Ah, port(#3005h)
loc_E80F:
  ; XREF IN: 0x0000E814(Code_Near_Jump)
  0000E80F  DC51103006        btst    #1, port(#3006h), TC1
  0000E814  0474F8            bcc     loc_E80F, !TC1  ; XREF OUT: 0x0000E80F:loc_E80F
  0000E817  DC51003006        btst    #0, port(#3006h), TC1
  0000E81C  6474              bcc     locret_E826, !TC1  ; XREF OUT: 0x0000E826:locret_E826
loc_E81E:
  ; XREF IN: 0x0000E823(Code_Near_Jump)
  0000E81E  DC51003006        btst    #0, port(#3006h), TC1
  0000E823  0464F8            bcc     loc_E81E, TC1  ; XREF OUT: 0x0000E81E:loc_E81E
locret_E826:
  ; XREF IN: 0x0000E81C(Code_Near_Jump)
  0000E826  4804              ret
