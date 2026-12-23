; ============================================================================
; Function: isr_vec_199
; Address:  0xFFF13BB8 - 0xFFF13C0B (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0031C (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_199:
  ; XREF IN: 0xFFF0031C(Code_Near_Jump)
  FFF13BB8  6040              sub     #4, sp
  FFF13BBA  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF13BBF  7543FF            mov.l   #-1, r3
  FFF13BC2  F158C7            bclr    #0, 0C7h[r5].b
  FFF13BC5  F25B1F02          bclr    #3, 21Fh[r5].b
  FFF13BC9  C303              mov.b   r3, 4+var_4[sp]
  FFF13BCB  FB4E208308        mov.l   #byte_88320, r4  ; XREF OUT: 0x00088320:byte_88320
loc_FFF13BD0:
  ; XREF IN: 0xFFF13BDF(Code_Near_Jump)
  FFF13BD0  F54609            btst    #6, 9[r4].b
  FFF13BD3  210E              bne.b   loc_FFF13BE1  ; XREF OUT: 0xFFF13BE1:loc_FFF13BE1
  FFF13BD5  5805              movu.b  4+var_4[sp], r5
  FFF13BD7  5801              movu.b  4+var_4[sp], r1
  FFF13BD9  6011              sub     #1, r1
  FFF13BDB  C301              mov.b   r1, 4+var_4[sp]
  FFF13BDD  6105              cmp     #0, r5
  FFF13BDF  21F1              bne.b   loc_FFF13BD0  ; XREF OUT: 0xFFF13BD0:loc_FFF13BD0
loc_FFF13BE1:
  ; XREF IN: 0xFFF13BD3(Code_Near_Jump)
  FFF13BE1  F14B09            bclr    #3, 9[r4].b
  FFF13BE4  F14301            bset    #3, 1[r4].b
  FFF13BE7  C303              mov.b   r3, 4+var_4[sp]
loc_FFF13BE9:
  ; XREF IN: 0xFFF13BF8(Code_Near_Jump)
  FFF13BE9  F54309            btst    #3, 9[r4].b
  FFF13BEC  210E              bne.b   loc_FFF13BFA  ; XREF OUT: 0xFFF13BFA:loc_FFF13BFA
  FFF13BEE  5805              movu.b  4+var_4[sp], r5
  FFF13BF0  5803              movu.b  4+var_4[sp], r3
  FFF13BF2  6013              sub     #1, r3
  FFF13BF4  C303              mov.b   r3, 4+var_4[sp]
  FFF13BF6  6105              cmp     #0, r5
  FFF13BF8  21F1              bne.b   loc_FFF13BE9  ; XREF OUT: 0xFFF13BE9:loc_FFF13BE9
loc_FFF13BFA:
  ; XREF IN: 0xFFF13BEC(Code_Near_Jump)
  FFF13BFA  F14C09            bclr    #4, 9[r4].b
  FFF13BFD  F14B09            bclr    #3, 9[r4].b
  FFF13C00  FB42F31A0100      mov.l   #byte_11AF3, r4  ; XREF OUT: 0x00011AF3:byte_11AF3
  FFF13C06  F84400            mov.b   #0, [r4]
  FFF13C09  6701              rtsd    #1
