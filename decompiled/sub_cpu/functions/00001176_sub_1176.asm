; ============================================================================
; Function: sub_1176
; Address:  0x00001176 - 0x00001196 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x00001158 (Boot_Vec_000_Reset) [Code_Near_Call]
; Callees (1):
;   -> 0x000016CC (sub_16CC) [Code_Near_Call]
; Strings referenced (1):
;   0x00017FF0: 'Icom Inc'
; ============================================================================

sub_1176:
  ; XREF IN: 0x00001158(Code_Near_Call)
  00001176  6DF2              push.w  r2
  00001178  1B87              subs    #2, sp
  0000117A  7A0000017FF0      mov.l   #Firmware_Signature_Str, er0; "Icom Inc"  ; XREF OUT: 0x00017FF0:Firmware_Signature_Str
  00001180  7A0100000540      mov.l   #0x540, er1
  00001186  79020009          mov.w   #9, r2
  0000118A  69F2              mov.w   r2, @sp
  0000118C  5E0016CC          jsr     sub_16CC:24  ; XREF OUT: 0x000016CC:sub_16CC
  00001190  0BF7              inc.l   #2, sp
  00001192  6D72              pop.w   r2
  00001194  5470              rts
