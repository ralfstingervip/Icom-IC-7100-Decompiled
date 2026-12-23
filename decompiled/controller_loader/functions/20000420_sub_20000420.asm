; ============================================================================
; Function: sub_20000420
; Address:  0x20000420 - 0x20000440 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x20000364 (sub_20000318) [Code_Near_Call]
; Callees (1):
;   -> 0x200003A4 (sub_200003A4) [Code_Near_Call]
; ============================================================================

sub_20000420:
  ; XREF IN: 0x20000364(Code_Near_Call)
  20000420  10B5              PUSH    {R4,LR}
  20000422  0446              MOV     R4, R0
  20000424  FFF7BEFF          BL      sub_200003A4  ; XREF OUT: 0x200003A4:sub_200003A4
  20000428  03E0              B       loc_20000432  ; XREF OUT: 0x20000432:loc_20000432
loc_2000042A:
  ; XREF IN: 0x20000436(Code_Near_Jump)
  2000042A  34B1              CBZ     R4, loc_2000043A  ; XREF OUT: 0x2000043A:loc_2000043A
  2000042C  FFF7BAFF          BL      sub_200003A4  ; XREF OUT: 0x200003A4:sub_200003A4
  20000430  641E              SUBS    R4, R4, #1
loc_20000432:
  ; XREF IN: 0x20000428(Code_Near_Jump)
  20000432  C0B2              UXTB    R0, R0
  20000434  0128              CMP     R0, #1
  20000436  F8D0              BEQ     loc_2000042A  ; XREF OUT: 0x2000042A:loc_2000042A
  20000438  04B9              CBNZ    R4, loc_2000043C  ; XREF OUT: 0x2000043C:loc_2000043C
loc_2000043A:
  ; XREF IN: 0x2000042A(Code_Near_Jump)
  2000043A  0520              MOVS    R0, #5
loc_2000043C:
  ; XREF IN: 0x20000438(Code_Near_Jump)
  2000043C  40B2              SXTB    R0, R0
  2000043E  10BD              POP     {R4,PC}
