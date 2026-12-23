; ============================================================================
; Function: sub_8001136
; Address:  0x08001136 - 0x08001152 (size=28 bytes, chunks=1)
; Callers (22):
;   <- 0x08001156 (sub_8001152) [Code_Near_Call]
;   <- 0x0800115C (sub_8001152) [Code_Near_Call]
;   <- 0x08001162 (sub_8001152) [Code_Near_Call]
;   <- 0x08001168 (sub_8001152) [Code_Near_Call]
;   <- 0x0800116E (sub_8001152) [Code_Near_Call]
;   <- 0x080011BE (sub_8001174) [Code_Near_Call]
;   <- 0x080011C4 (sub_8001174) [Code_Near_Call]
;   <- 0x080011CA (sub_8001174) [Code_Near_Call]
;   <- 0x080011D0 (sub_8001174) [Code_Near_Call]
;   <- 0x080011D6 (sub_8001174) [Code_Near_Call]
;   <- 0x080011DC (sub_8001174) [Code_Near_Call]
;   <- 0x080011E2 (sub_8001174) [Code_Near_Call]
;   <- 0x0800129C (sub_8001174) [Code_Near_Call]
;   <- 0x080013A6 (sub_8001348) [Code_Near_Call]
;   <- 0x080013BA (sub_8001348) [Code_Near_Call]
;   <- 0x080013EE (sub_8001348) [Code_Near_Call]
;   <- 0x08001430 (sub_8001348) [Code_Near_Call]
;   <- 0x0800143A (sub_8001348) [Code_Near_Call]
;   <- 0x08001460 (sub_8001348) [Code_Near_Call]
;   <- 0x08001466 (sub_8001348) [Code_Near_Call]
;   <- 0x080014F4 (sub_8001348) [Code_Near_Call]
;   <- 0x08001502 (sub_8001348) [Code_Near_Call]
; Callees (2):
;   -> 0x08001A30 (sub_8001A30) [Code_Near_Call]
;   -> 0x08001A40 (sub_8001A40) [Code_Near_Call]
; ============================================================================

sub_8001136:
  ; XREF IN: 0x08001156(Code_Near_Call), 0x0800115C(Code_Near_Call), 0x08001162(Code_Near_Call), 0x08001168(Code_Near_Call), 0x0800116E(Code_Near_Call), 0x080011BE(Code_Near_Call), 0x080011C4(Code_Near_Call), 0x080011CA(Code_Near_Call), ... (+14)
  08001136  10B5              PUSH    {R4,LR}
  08001138  DFF80845          LDR.W   R4, =USART3_SR  ; XREF OUT: 0x08001644:off_8001644, 0x40004800:USART3_SR
  0800113C  0146              MOV     R1, R0
  0800113E  2046              MOV     R0, R4
  08001140  00F076FC          BL      sub_8001A30  ; XREF OUT: 0x08001A30:sub_8001A30
loc_8001144:
  ; XREF IN: 0x0800114E(Code_Near_Jump)
  08001144  4021              MOVS    R1, #0x40 ; '@'
  08001146  2046              MOV     R0, R4
  08001148  00F07AFC          BL      sub_8001A40  ; XREF OUT: 0x08001A40:sub_8001A40
  0800114C  0028              CMP     R0, #0
  0800114E  F9D0              BEQ     loc_8001144  ; XREF OUT: 0x08001144:loc_8001144
  08001150  10BD              POP     {R4,PC}
