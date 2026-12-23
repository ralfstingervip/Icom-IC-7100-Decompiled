; ============================================================================
; Function: sub_200003E4
; Address:  0x200003E4 - 0x20000400 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x20000322 (sub_20000318) [Code_Near_Call]
; Callees (1):
;   -> 0x20000382 (sub_20000382) [Code_Near_Call]
; ============================================================================

sub_200003E4:
  ; XREF IN: 0x20000322(Code_Near_Call)
  200003E4  10B5              PUSH    {R4,LR}
  200003E6  0446              MOV     R4, R0
  200003E8  FFF7CBFF          BL      sub_20000382  ; XREF OUT: 0x20000382:sub_20000382
  200003EC  03E0              B       loc_200003F6  ; XREF OUT: 0x200003F6:loc_200003F6
loc_200003EE:
  ; XREF IN: 0x200003F8(Code_Near_Jump)
  200003EE  2CB1              CBZ     R4, loc_200003FC  ; XREF OUT: 0x200003FC:loc_200003FC
  200003F0  FFF7C7FF          BL      sub_20000382  ; XREF OUT: 0x20000382:sub_20000382
  200003F4  641E              SUBS    R4, R4, #1
loc_200003F6:
  ; XREF IN: 0x200003EC(Code_Near_Jump)
  200003F6  0128              CMP     R0, #1
  200003F8  F9D0              BEQ     loc_200003EE  ; XREF OUT: 0x200003EE:loc_200003EE
  200003FA  04B9              CBNZ    R4, locret_200003FE  ; XREF OUT: 0x200003FE:locret_200003FE
loc_200003FC:
  ; XREF IN: 0x200003EE(Code_Near_Jump)
  200003FC  0520              MOVS    R0, #5
locret_200003FE:
  ; XREF IN: 0x200003FA(Code_Near_Jump)
  200003FE  10BD              POP     {R4,PC}
