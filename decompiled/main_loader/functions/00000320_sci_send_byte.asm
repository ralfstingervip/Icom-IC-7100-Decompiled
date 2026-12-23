; ============================================================================
; Function: sci_send_byte
; Address:  0x00000320 - 0x00000341 (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0x000003A2 (cmd_dispatch) [Code_Near_Call]
;   <- 0x000003C0 (cmd_dispatch) [Code_Near_Call]
; ============================================================================

sci_send_byte:
  ; XREF IN: 0x000003A2(Code_Near_Call), 0x000003C0(Code_Near_Call)
  00000320  6040              sub     #4, sp
  00000322  FB5E508208        mov.l   #SCI2_SMR, r5  ; XREF OUT: 0x00088250:SCI2_SMR
  00000327  F15C02            bclr    #4, 2[r5].b
loc_32A:
  ; XREF IN: 0x0000032D(Code_Near_Jump)
  0000032A  F55704            btst    #7, 4[r5].b
  0000032D  20FD              beq.b   loc_32A  ; XREF OUT: 0x0000032A:loc_32A
  0000032F  80D9              mov.b   r1, 3[r5]
  00000331  F15F04            bclr    #7, 4[r5].b
loc_334:
  ; XREF IN: 0x00000337(Code_Near_Jump)
  00000334  F55204            btst    #2, 4[r5].b
  00000337  20FD              beq.b   loc_334  ; XREF OUT: 0x00000334:loc_334
  00000339  C15005            mov.b   5[r5], 4+var_4[sp]
  0000033C  F15402            bset    #4, 2[r5].b
  0000033F  6701              rtsd    #1
