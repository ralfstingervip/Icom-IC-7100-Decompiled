; ============================================================================
; Function: sub_E828
; Address:  0x0000E828 - 0x0000E867 (size=63 bytes, chunks=1)
; Callers (3):
;   <- 0x0000E2D9 (sub_E2A6) [Code_Near_Call]
;   <- 0x0000E432 (sub_E406) [Code_Near_Call]
;   <- 0x0000E53B (sub_E51A) [Code_Near_Call]
; ============================================================================

sub_E828:
  ; XREF IN: 0x0000E2D9(Code_Near_Call), 0x0000E432(Code_Near_Call), 0x0000E53B(Code_Near_Call)
  0000E828  DC51003006        btst    #0, port(#3006h), TC1
  0000E82D  6474              bcc     loc_E837, !TC1  ; XREF OUT: 0x0000E837:loc_E837
loc_E82F:
  ; XREF IN: 0x0000E834(Code_Near_Jump)
  0000E82F  DC51003006        btst    #0, port(#3006h), TC1
  0000E834  0464F8            bcc     loc_E82F, TC1  ; XREF OUT: 0x0000E82F:loc_E82F
loc_E837:
  ; XREF IN: 0x0000E82D(Code_Near_Jump)
  0000E837  A9513004          mov     port(#3004h), AR1
  0000E83B  7DF00009          and     #0F000h, AR1, AC0
  0000E83F  C0513004          mov     AC0, port(#3004h)
  0000E843  FB5104003009      mov     #400h, port(#3009h)
  0000E849  E6513A3005        mov     #3Ah, port(#3005h)
loc_E84E:
  ; XREF IN: 0x0000E853(Code_Near_Jump)
  0000E84E  DC51103006        btst    #1, port(#3006h), TC1
  0000E853  0474F8            bcc     loc_E84E, !TC1  ; XREF OUT: 0x0000E84E:loc_E84E
  0000E856  DC51003006        btst    #0, port(#3006h), TC1
  0000E85B  6474              bcc     locret_E865, !TC1  ; XREF OUT: 0x0000E865:locret_E865
loc_E85D:
  ; XREF IN: 0x0000E862(Code_Near_Jump)
  0000E85D  DC51003006        btst    #0, port(#3006h), TC1
  0000E862  0464F8            bcc     loc_E85D, TC1  ; XREF OUT: 0x0000E85D:loc_E85D
locret_E865:
  ; XREF IN: 0x0000E85B(Code_Near_Jump)
  0000E865  4804              ret
