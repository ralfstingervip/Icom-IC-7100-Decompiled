; ============================================================================
; Function: sub_FFF3651D
; Address:  0xFFF3651D - 0xFFF3653D (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF36342 (sub_FFF362FF) [Code_Near_Call]
;   <- 0xFFF363DE (sub_FFF363A5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF024D5 (sub_FFF024D5) [Code_Near_Call]
; ============================================================================

sub_FFF3651D:
  ; XREF IN: 0xFFF36342(Code_Near_Call), 0xFFF363DE(Code_Near_Call)
  FFF3651D  FB4294070000      mov.l   #byte_794, r4  ; XREF OUT: 0x00000794:byte_794
  FFF36523  C341              mov.b   r1, [r4]
  FFF36525  5B11              movu.b  r1, r1
  FFF36527  05AEBFFC          bsr.a   sub_FFF024D5  ; XREF OUT: 0xFFF024D5:sub_FFF024D5
  FFF3652B  FB5E10C008        mov.l   #byte_8C010, r5  ; XREF OUT: 0x0008C010:byte_8C010
  FFF36530  F15220            bset    #2, 20h[r5].b
  FFF36533  03                nop
  FFF36534  03                nop
  FFF36535  03                nop
  FFF36536  03                nop
  FFF36537  03                nop
  FFF36538  03                nop
  FFF36539  F15A20            bclr    #2, 20h[r5].b
  FFF3653C  02                rts
