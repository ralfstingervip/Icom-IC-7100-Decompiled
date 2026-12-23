; ============================================================================
; Function: sub_E8F0
; Address:  0x0000E8F0 - 0x0000E92F (size=63 bytes, chunks=1)
; ============================================================================

sub_E8F0:
  0000E8F0  DC51003006        btst    #0, port(#3006h), TC1
  0000E8F5  6474              bcc     loc_E8FF, !TC1  ; XREF OUT: 0x0000E8FF:loc_E8FF
loc_E8F7:
  ; XREF IN: 0x0000E8FC(Code_Near_Jump)
  0000E8F7  DC51003006        btst    #0, port(#3006h), TC1
  0000E8FC  0464F8            bcc     loc_E8F7, TC1  ; XREF OUT: 0x0000E8F7:loc_E8F7
loc_E8FF:
  ; XREF IN: 0x0000E8F5(Code_Near_Jump)
  0000E8FF  A9513004          mov     port(#3004h), AR1
  0000E903  7DF00009          and     #0F000h, AR1, AC0
  0000E907  C0513004          mov     AC0, port(#3004h)
  0000E90B  FB5160003009      mov     #6000h, port(#3009h)
  0000E911  E6513A3005        mov     #3Ah, port(#3005h)
loc_E916:
  ; XREF IN: 0x0000E91B(Code_Near_Jump)
  0000E916  DC51103006        btst    #1, port(#3006h), TC1
  0000E91B  0474F8            bcc     loc_E916, !TC1  ; XREF OUT: 0x0000E916:loc_E916
  0000E91E  DC51003006        btst    #0, port(#3006h), TC1
  0000E923  6474              bcc     locret_E92D, !TC1  ; XREF OUT: 0x0000E92D:locret_E92D
loc_E925:
  ; XREF IN: 0x0000E92A(Code_Near_Jump)
  0000E925  DC51003006        btst    #0, port(#3006h), TC1
  0000E92A  0464F8            bcc     loc_E925, TC1  ; XREF OUT: 0x0000E925:loc_E925
locret_E92D:
  ; XREF IN: 0x0000E923(Code_Near_Jump)
  0000E92D  4804              ret
