; ============================================================================
; Function: sub_802EAD4
; Address:  0x0802EAD4 - 0x0802EB0E (size=58 bytes, chunks=1)
; Callers (2):
;   <- 0x0802E480 (sub_802E3E8) [Code_Near_Jump]
;   <- 0x0802F2B2 (sub_802F270) [Code_Near_Call]
; Callees (1):
;   -> 0x08004596 (sub_8004596) [Code_Near_Jump]
; ============================================================================

sub_802EAD4:
  ; XREF IN: 0x0802F2B2(Code_Near_Call)
  0802EAD4  18B4              PUSH    {R3,R4}
  0802EAD6  0024              MOVS    R4, #0
  0802EAD8  4128              CMP     R0, #0x41 ; 'A'
  0802EADA  08D0              BEQ     loc_802EAEE  ; XREF OUT: 0x0802EAEE:loc_802EAEE
  0802EADC  0ED3              BCC     loc_802EAFC  ; XREF OUT: 0x0802EAFC:loc_802EAFC
  0802EADE  4328              CMP     R0, #0x43 ; 'C'
  0802EAE0  09D0              BEQ     loc_802EAF6  ; XREF OUT: 0x0802EAF6:loc_802EAF6
  0802EAE2  06D3              BCC     loc_802EAF2  ; XREF OUT: 0x0802EAF2:loc_802EAF2
  0802EAE4  4528              CMP     R0, #0x45 ; 'E'
  0802EAE6  08D0              BEQ     loc_802EAFA  ; XREF OUT: 0x0802EAFA:loc_802EAFA
  0802EAE8  38BF              IT CC
  0802EAEA  1024              MOVCC   R4, #0x10
  0802EAEC  06E0              B       loc_802EAFC  ; XREF OUT: 0x0802EAFC:loc_802EAFC
loc_802EAEE:
  ; XREF IN: 0x0802EADA(Code_Near_Jump)
  0802EAEE  0D24              MOVS    R4, #0xD
  0802EAF0  04E0              B       loc_802EAFC  ; XREF OUT: 0x0802EAFC:loc_802EAFC
loc_802EAF2:
  ; XREF IN: 0x0802EAE2(Code_Near_Jump)
  0802EAF2  0E24              MOVS    R4, #0xE
  0802EAF4  02E0              B       loc_802EAFC  ; XREF OUT: 0x0802EAFC:loc_802EAFC
loc_802EAF6:
  ; XREF IN: 0x0802EAE0(Code_Near_Jump)
  0802EAF6  0F24              MOVS    R4, #0xF
  0802EAF8  00E0              B       loc_802EAFC  ; XREF OUT: 0x0802EAFC:loc_802EAFC
loc_802EAFA:
  ; XREF IN: 0x0802EAE6(Code_Near_Jump)
  0802EAFA  1124              MOVS    R4, #0x11
loc_802EAFC:
  ; XREF IN: 0x0802EADC(Code_Near_Jump), 0x0802EAEC(Code_Near_Jump), 0x0802EAF0(Code_Near_Jump), 0x0802EAF4(Code_Near_Jump), 0x0802EAF8(Code_Near_Jump)
  0802EAFC  0023              MOVS    R3, #0
  0802EAFE  0FF21000          ADR.W   R0, unk_802EB10  ; XREF OUT: 0x0802EB10:unk_802EB10
loc_802EB02:
  ; XREF IN: 0x0802E480(Code_Near_Jump)
  0802EB02  00EBC400          ADD.W   R0, R0, R4,LSL#3
  0802EB06  01B0              ADD     SP, SP, #4
  0802EB08  10BC              POP     {R4}
  0802EB0A  D5F744BD          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
