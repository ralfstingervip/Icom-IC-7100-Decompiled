; ============================================================================
; Function: sub_E635
; Address:  0x0000E635 - 0x0000E69C (size=103 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E524 (sub_E51A) [Code_Near_Call]
; ============================================================================

sub_E635:
  ; XREF IN: 0x0000E524(Code_Near_Call)
  0000E635  2241              mov     T0, AC1
  0000E637  DC51003006        btst    #0, port(#3006h), TC1
  0000E63C  6474              bcc     loc_E646, !TC1  ; XREF OUT: 0x0000E646:loc_E646
loc_E63E:
  ; XREF IN: 0x0000E643(Code_Near_Jump)
  0000E63E  DC51003006        btst    #0, port(#3006h), TC1
  0000E643  0464F8            bcc     loc_E63E, TC1  ; XREF OUT: 0x0000E63E:loc_E63E
loc_E646:
  ; XREF IN: 0x0000E63C(Code_Near_Jump)
  0000E646  A9513004          mov     port(#3004h), AR1
  0000E64A  7DF00009          and     #0F000h, AR1, AC0
  0000E64E  EC0000            bset    @0, AC0
  0000E651  C0513004          mov     AC0, port(#3004h)
  0000E655  FB5101003009      mov     #100h, port(#3009h)
  0000E65B  E6513A3005        mov     #3Ah, port(#3005h)
loc_E660:
  ; XREF IN: 0x0000E665(Code_Near_Jump)
  0000E660  DC51103006        btst    #1, port(#3006h), TC1
  0000E665  0474F8            bcc     loc_E660, !TC1  ; XREF OUT: 0x0000E660:loc_E660
  0000E668  DC51003006        btst    #0, port(#3006h), TC1
  0000E66D  6474              bcc     loc_E677, !TC1  ; XREF OUT: 0x0000E677:loc_E677
loc_E66F:
  ; XREF IN: 0x0000E674(Code_Near_Jump)
  0000E66F  DC51003006        btst    #0, port(#3006h), TC1
  0000E674  0464F8            bcc     loc_E66F, TC1  ; XREF OUT: 0x0000E66F:loc_E66F
loc_E677:
  ; XREF IN: 0x0000E66D(Code_Near_Jump)
  0000E677  101708            sftl    AC1, #8, AC0
  0000E67A  C0513009          mov     AC0, port(#3009h)
  0000E67E  E6513A3005        mov     #3Ah, port(#3005h)
loc_E683:
  ; XREF IN: 0x0000E688(Code_Near_Jump)
  0000E683  DC51103006        btst    #1, port(#3006h), TC1
  0000E688  0474F8            bcc     loc_E683, !TC1  ; XREF OUT: 0x0000E683:loc_E683
  0000E68B  DC51003006        btst    #0, port(#3006h), TC1
  0000E690  6474              bcc     locret_E69A, !TC1  ; XREF OUT: 0x0000E69A:locret_E69A
loc_E692:
  ; XREF IN: 0x0000E697(Code_Near_Jump)
  0000E692  DC51003006        btst    #0, port(#3006h), TC1
  0000E697  0464F8            bcc     loc_E692, TC1  ; XREF OUT: 0x0000E692:loc_E692
locret_E69A:
  ; XREF IN: 0x0000E690(Code_Near_Jump)
  0000E69A  4804              ret
