; ============================================================================
; Function: sub_FFF3DDF2
; Address:  0xFFF3DDF2 - 0xFFF3DE2B (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06078 (sub_FFF05F65) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF3DFF7 (sub_FFF3DFF7) [Code_Near_Call]
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF3E140 (sub_FFF3E140) [Code_Near_Call]
; ============================================================================

sub_FFF3DDF2:
  ; XREF IN: 0xFFF06078(Code_Near_Call)
  FFF3DDF2  7EA6              push.l  r6
  FFF3DDF4  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DDFA  F052              bset    #2, [r5].b
  FFF3DDFC  39AC00            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DDFF  39F801            bsr.w   sub_FFF3DFF7  ; XREF OUT: 0xFFF3DFF7:sub_FFF3DFF7
  FFF3DE02  FB1A000C          mov.l   #0C00h, r1
  FFF3DE06  05802600          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3DE0A  FB4E11C008        mov.l   #byte_8C011, r4  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3DE0F  6606              mov.l   #0, r6
loc_FFF3DE11:
  ; XREF IN: 0xFFF3DE1E(Code_Near_Jump)
  FFF3DE11  F54140            btst    #1, 40h[r4].b
  FFF3DE14  200E              beq.b   loc_FFF3DE22  ; XREF OUT: 0xFFF3DE22:loc_FFF3DE22
  FFF3DE16  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3DE1B  F5507A            btst    #0, 7Ah[r5].b
  FFF3DE1E  20F3              beq.b   loc_FFF3DE11  ; XREF OUT: 0xFFF3DE11:loc_FFF3DE11
  FFF3DE20  6616              mov.l   #1, r6
loc_FFF3DE22:
  ; XREF IN: 0xFFF3DE14(Code_Near_Jump)
  FFF3DE22  6106              cmp     #0, r6
  FFF3DE24  1C                bne.s   loc_FFF3DE28  ; XREF OUT: 0xFFF3DE28:loc_FFF3DE28
  FFF3DE25  391B03            bsr.w   sub_FFF3E140  ; XREF OUT: 0xFFF3E140:sub_FFF3E140
loc_FFF3DE28:
  ; XREF IN: 0xFFF3DE24(Code_Near_Jump)
  FFF3DE28  3F6601            rtsd    #4, r6-r6
