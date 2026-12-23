; ============================================================================
; Function: sub_169AA
; Address:  0x000169AA - 0x00016A20 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0x00016A78 (sub_16A5A) [Code_Near_Call]
; ============================================================================

sub_169AA:
  ; XREF IN: 0x00016A78(Code_Near_Call)
  000169AA  2249              mov     T0, AR1
  000169AC  180709            and     #7, AR1, AC0
  000169AF  10470C            sftl    AC0, #12, AC1
loc_169B2:
  ; XREF IN: 0x00016A0C(Code_Near_Jump)
  000169B2  AA517012          mov     port(#7012h), AR2
  000169B6  EC16A2            bclr    @0Bh, AR2
  000169B9  CA517012          mov     AR2, port(#7012h)
  000169BD  AA517012          mov     port(#7012h), AR2
  000169C1  EC14A0            bset    @0Ah, AR2
  000169C4  CA517012          mov     AR2, port(#7012h)
  000169C8  AA517012          mov     port(#7012h), AR2
  000169CC  7D8FFFAA          and     #8FFFh, AR2, AR2
  000169D0  2A1A              or      AC1, AR2
  000169D2  CA517012          mov     AR2, port(#7012h)
  000169D6  AA517012          mov     port(#7012h), AR2
  000169DA  EC1EA0            bset    @0Fh, AR2
  000169DD  CA517012          mov     AR2, port(#7012h)
loc_169E1:
  ; XREF IN: 0x000169E6(Code_Near_Jump)
  000169E1  DC51F07014        btst    #0Fh, port(#7014h), TC1
  000169E6  0474F8            bcc     loc_169E1, !TC1  ; XREF OUT: 0x000169E1:loc_169E1
  000169E9  DC51F07014        btst    #0Fh, port(#7014h), TC1
  000169EE  6474              bcc     loc_169F8, !TC1  ; XREF OUT: 0x000169F8:loc_169F8
loc_169F0:
  ; XREF IN: 0x000169F5(Code_Near_Jump)
  000169F0  DC51F07014        btst    #0Fh, port(#7014h), TC1
  000169F5  0464F8            bcc     loc_169F0, TC1  ; XREF OUT: 0x000169F0:loc_169F0
loc_169F8:
  ; XREF IN: 0x000169EE(Code_Near_Jump)
  000169F8  AA517014          mov     port(#7014h), AR2
  000169FC  7D03FF4A          and     #3FFh, AR2, T0
  00016A00  A0517012          mov     port(#7012h), AC0
  00016A04  767000A0          bfxtr   #7000h, AC0, AR2
  00016A08  12AC94            cmpu    AR2 != AR1, TC1
  00016A0B  21                || nop
  00016A0C  0464A3            bcc     loc_169B2, TC1  ; XREF OUT: 0x000169B2:loc_169B2
  00016A0F  A9517012          mov     port(#7012h), AR1
  00016A13  EC1892            bclr    @0Ch, AR1
  00016A16  7E600099          or      #6000h, AR1, AR1
  00016A1A  C9517012          mov     AR1, port(#7012h)
  00016A1E  4804              ret
